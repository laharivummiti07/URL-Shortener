# URL Shortener (React + Vite + Tailwind + Supabase)

Original project: https://github.com/piyush-eon/url-shortener (tutorial: https://youtu.be/geIwBIuo-ug)

## Run it
1. Install Node.js 20 or newer.
2. Create a free project at https://supabase.com
3. In Supabase, open SQL Editor, paste all of `supabase-setup.sql`, click Run.
4. In Authentication > Sign In / Providers > Email, turn OFF "Confirm email".
5. Copy your Project URL and anon (publishable) key from the project's API settings into the `.env` file.
6. In this folder run:

       npm install
       npm run dev

7. Open http://localhost:5173

Short links use your own address (for example http://localhost:5173/abc123), so they
work only on your computer until you deploy the site.
