# My Online Junk Journal v2
Export your existing journal from v1 BEFORE updating. Create a Supabase project, run setup.sql once in SQL Editor, enable email authentication and set Site URL to your GitHub Pages URL. Copy Project URL and publishable (or legacy anon) key into config.js. Never use service_role or secret keys. Upload index.html, style.css, app.js, config.js and cover.png to repository root. Sign up, confirm email if required, then sign in. New journals start empty. Import your old backup if desired. Images are compressed and stored as JSON in the database for this prototype; large journals will need object storage and pagination. Keep backups. No map service. Location is plain text.

Gallery: choose Edit order, drag pages or use the arrows, then Save order. The saved array controls the journal sequence. No database migration is needed.

V2.3: upload index.html, style.css, app.js. Optional: run optional-fast-save.sql in Supabase SQL Editor for incremental saves; without it the app uses the original full save. Existing data and RLS remain unchanged.
