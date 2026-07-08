-- ============================================================
-- House Hunt — Supabase one-time setup
-- Run this ONCE in your Supabase project:
--   Dashboard -> SQL Editor -> New query -> paste this -> Run
-- Safe to re-run (uses IF NOT EXISTS / conditional guards).
-- ============================================================

-- 1) Shared state table: one row per house-hunt "space"
create table if not exists public.spaces (
  id         uuid primary key,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.spaces enable row level security;

-- Access model: the space id (a random UUID in your share link) is the secret.
-- Anyone who knows the id can read/write that space.
drop policy if exists "spaces_anon_all" on public.spaces;
create policy "spaces_anon_all" on public.spaces
  for all to anon using (true) with check (true);

-- 2) Realtime so Karl & Martin see each other's changes live
do $$
begin
  alter publication supabase_realtime add table public.spaces;
exception when duplicate_object then null;  -- already added, ignore
end $$;

-- 3) Storage bucket for photos taken at viewings (public read)
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

-- 4) Allow anon to read / upload / delete photos in that bucket
drop policy if exists "photos_read" on storage.objects;
create policy "photos_read" on storage.objects
  for select to anon using (bucket_id = 'photos');

drop policy if exists "photos_insert" on storage.objects;
create policy "photos_insert" on storage.objects
  for insert to anon with check (bucket_id = 'photos');

drop policy if exists "photos_delete" on storage.objects;
create policy "photos_delete" on storage.objects
  for delete to anon using (bucket_id = 'photos');
