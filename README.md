# Enteral drug guide: Supabase + Netlify setup

1. supabase.com > New project. Authentication > Providers > Email: turn OFF "Allow new users to sign up".
2. Authentication > Users > Add user: your email + password (this is the only account that can edit).
3. SQL Editor: paste supabase.sql (replace YOUR_EMAIL in all 5 places) and Run.
4. Project Settings > API: copy the Project URL and the anon public key.
5. Open index.html, replace PASTE_SUPABASE_URL and PASTE_SUPABASE_ANON_KEY near the top of the script.
6. app.netlify.com > Add new site > Deploy manually > drag this whole folder in.
7. Open the Netlify link, tap "Owner login", sign in. Share the link with everyone; they see it read-only and live.
