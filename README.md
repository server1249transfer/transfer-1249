# Server 1249 — Transfer Center

A responsive, trilingual (EN/PT/ES) transfer-intake site for Last War server 1249.

## What's included
- Original dark / neon military-inspired design
- English, Portuguese and Spanish interface
- Transfer interest form
- ReAP / sister-alliance preference routing
- Supabase-backed submissions
- Admin sign-in, roster view and Excel (.xlsx) export
- Row-level security: public visitors can submit but cannot read the roster

## Setup (one-time)
1. Create a free project at https://supabase.com/.
2. Open **SQL Editor** and run `supabase-schema.sql`.
3. In Supabase, open **Project Settings → API** and copy the Project URL and anon/public key.
4. In `index.html`, replace:
   - `YOUR_SUPABASE_PROJECT_URL`
   - `YOUR_SUPABASE_ANON_KEY`
5. In Supabase **Authentication → Users**, create an admin user with an email and password.
6. Copy that user's UUID. In SQL Editor, run:
   `insert into public.transfer_admins (user_id) values ('YOUR-USER-UUID');`
7. Publish the contents of this folder using GitHub Pages:
   - Create a GitHub repository, e.g. `transfer-1249`.
   - Upload `index.html` (and keep `supabase-schema.sql` / README for your records).
   - In repository **Settings → Pages**, deploy from the `main` branch, root folder.
8. Open the published URL and test one registration and admin login.

## Important
- Do not put a Supabase `service_role` key in this website. Only use the anon/public key.
- Keep admin access restricted by adding only trusted recruitment staff UUIDs to `transfer_admins`.
- The alliance options are intentionally broad at this stage. Add sister-alliance names once the 1249 leadership confirms the exact list.
- The form currently collects estimated stats and does not verify game screenshots or account ownership.
