-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- Replace YOUR_EMAIL with the email of your owner account.
create table if not exists entries(
  id text primary key,
  data jsonb not null default '{}',
  deleted boolean not null default false,
  updated_at timestamptz not null default now()
);
alter table entries enable row level security;
create policy "anyone can read" on entries for select using (true);
create policy "owner can write" on entries for all to authenticated
  using ((auth.jwt()->>'email') = 'YOUR_EMAIL') with check ((auth.jwt()->>'email') = 'YOUR_EMAIL');
alter publication supabase_realtime add table entries;

insert into storage.buckets(id,name,public) values('drug-images','drug-images',true) on conflict do nothing;
create policy "anyone can view images" on storage.objects for select using (bucket_id='drug-images');
create policy "owner uploads images" on storage.objects for insert to authenticated
  with check (bucket_id='drug-images' and (auth.jwt()->>'email')='YOUR_EMAIL');
create policy "owner deletes images" on storage.objects for delete to authenticated
  using (bucket_id='drug-images' and (auth.jwt()->>'email')='YOUR_EMAIL');
