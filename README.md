# FC Marketing Website

Next.js + Supabase website starter for fcmarketing.com.

## Features
- Responsive public marketing website
- Public posts feed and individual post pages
- Admin email/password login
- Admin dashboard: add posts with text, photos and videos; publish or save drafts; unpublish, edit and delete posts
- Supabase database and storage policies

## Setup
1. Create a Supabase project.
2. Run `supabase/schema.sql` in the Supabase SQL Editor.
3. Create a public Storage bucket named `post-media`.
4. Create an admin user in Supabase Authentication (disable public sign-ups).
5. Copy that user's UUID and run the final insert statement in the SQL file.
6. Copy `.env.example` to `.env.local` and enter the Supabase Project URL and anon key.
7. Run `npm install` then `npm run dev`.
8. Open `http://localhost:3000`; admin page is `/admin/login`.

## Deployment
Import this GitHub repository into Vercel. Add the environment variables in Vercel. Add `fcmarketing.com` under Vercel Project Settings > Domains and follow the DNS records shown by Vercel. Domain registration and DNS changes require access to the domain registrar account.

Before launch, replace the WhatsApp placeholder in `app/page.tsx` with the official business number and add approved contact and social details.
