# URL Shortener

A web app that turns long links into short ones, creates a QR code for each link and shows click statistics.

## Features

- Signup and login, with a profile picture
- Short links, with an optional custom name
- QR code for every link, with download
- Click count, city and device statistics
- Search and delete your links

## Tech stack

React, Vite, Tailwind CSS, shadcn/ui, Recharts and Supabase (database, authentication and storage).

## Requirements

- Node.js 20 or newer
- A free [Supabase](https://supabase.com) account

## Setup

1. Create a new project in Supabase.
2. Open **SQL Editor**, paste all of `supabase-setup.sql` and click **Run** (once only).
3. Under **Authentication > Sign In / Providers > Email**, turn off **Confirm email** for local testing.
4. Put your Project URL and publishable (or anon) key in `.env`:

   ```
   VITE_SUPABASE_URL=https://your-project-id.supabase.co
   VITE_SUPABASE_KEY=your-publishable-key
   ```

5. In the folder that contains `package.json`, run:

   ```
   npm install
   npm run dev
   ```

6. Open http://localhost:5173

## Commands

| Command | What it does |
| --- | --- |
| `npm run dev` | Starts the app on your computer |
| `npm run build` | Creates the production files in `dist` |
| `npm run preview` | Previews the production build |

## Project structure

```
public/              Images and logo
src/components/      Reusable interface parts
src/db/              Supabase queries
src/pages/           Landing, login, dashboard, link and redirect pages
supabase-setup.sql   Database, security rules and storage setup
```

## Changing the banner

Replace `public/banner1.jpg` with your own image, using the same filename.

## Troubleshooting

- **`Could not read package.json`:** you are in the wrong folder. Move into the folder that contains it.
- **Blank page or login fails:** check the values in `.env`, then restart `npm run dev`.
- **Short link works only on your computer:** this is expected until you deploy the site.

## Credits

Based on [piyush-eon/url-shortener](https://github.com/piyush-eon/url-shortener) and its [video tutorial](https://youtu.be/geIwBIuo-ug).
