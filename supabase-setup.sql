-- Run this once in Supabase: SQL Editor > New query > Run
create table public.urls (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  title text not null,
  original_url text not null,
  short_url text not null unique,
  custom_url text unique,
  qr text,
  user_id uuid not null references auth.users (id) on delete cascade
);

create table public.clicks (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  url_id bigint not null references public.urls (id) on delete cascade,
  city text,
  country text,
  device text
);

alter table public.urls enable row level security;
alter table public.clicks enable row level security;

create policy "owner reads urls" on public.urls for select to authenticated using (auth.uid() = user_id);
create policy "owner adds urls" on public.urls for insert to authenticated with check (auth.uid() = user_id);
create policy "owner deletes urls" on public.urls for delete to authenticated using (auth.uid() = user_id);

create policy "anyone records clicks" on public.clicks for insert to anon, authenticated with check (true);
create policy "owner reads clicks" on public.clicks for select to authenticated
  using (exists (select 1 from public.urls u where u.id = url_id and u.user_id = auth.uid()));

-- Lets visitors open one short link without being able to list everyone's links
create function public.get_long_url(slug text)
returns table (id bigint, original_url text)
language sql security definer set search_path = ''
as $$
  select u.id, u.original_url from public.urls u
  where u.short_url = slug or u.custom_url = slug
  limit 1;
$$;
grant execute on function public.get_long_url(text) to anon, authenticated;

grant select, insert, delete on public.urls to authenticated;
grant insert on public.clicks to anon, authenticated;
grant select on public.clicks to authenticated;

insert into storage.buckets (id, name, public) values ('qrs', 'qrs', true), ('profile_pic', 'profile_pic', true)
on conflict (id) do nothing;

create policy "upload qr" on storage.objects for insert to authenticated with check (bucket_id = 'qrs');
create policy "upload profile pic" on storage.objects for insert to anon, authenticated with check (bucket_id = 'profile_pic');
