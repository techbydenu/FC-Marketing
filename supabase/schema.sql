-- Run in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.admin_users(user_id uuid primary key references auth.users(id) on delete cascade,created_at timestamptz not null default now());
create table if not exists public.posts(id uuid primary key default gen_random_uuid(),title text not null,slug text not null unique,category text default 'Updates',body text default '',media_urls text[] not null default '{}',published boolean not null default false,created_at timestamptz not null default now());
alter table public.admin_users enable row level security;
alter table public.posts enable row level security;
create policy "Admin can read own record" on public.admin_users for select to authenticated using(user_id=auth.uid());
create policy "Public reads published; admins read all" on public.posts for select to anon,authenticated using(published=true or exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "Admins insert posts" on public.posts for insert to authenticated with check(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "Admins update posts" on public.posts for update to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid())) with check(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "Admins delete posts" on public.posts for delete to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
-- Create a PUBLIC storage bucket named post-media in Supabase Storage, then apply:
create policy "Public can view post media" on storage.objects for select to anon,authenticated using(bucket_id='post-media');
create policy "Admins upload media" on storage.objects for insert to authenticated with check(bucket_id='post-media' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "Admins delete media" on storage.objects for delete to authenticated using(bucket_id='post-media' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
-- Create the admin user in Supabase Authentication, then run:
-- insert into public.admin_users(user_id) values('YOUR_AUTH_USER_UUID');
