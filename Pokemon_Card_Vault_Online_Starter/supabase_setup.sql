-- Pokémon Card Vault Online: run this whole script in Supabase > SQL Editor.
-- Creates per-user card/sales tables, row-level security, and private photo storage.

create extension if not exists pgcrypto;

create table if not exists public.cards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id text not null,
  name text not null,
  set_name text default '',
  card_number text default '',
  language text default 'English',
  rarity text default '',
  condition text default 'NM',
  quantity integer not null default 1 check (quantity > 0),
  purchase_date date,
  source text default '',
  cost numeric(12,2) not null default 0,
  market_value numeric(12,2) not null default 0,
  storage_location text default '',
  for_sale boolean not null default true,
  notes text default '',
  front_path text,
  back_path text,
  is_sold boolean not null default false,
  created_at timestamptz not null default now(),
  unique(user_id, card_id)
);

create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id uuid references public.cards(id) on delete set null,
  card_code text not null,
  card_name text not null,
  sale_date date not null,
  platform text not null default 'Other',
  price numeric(12,2) not null default 0,
  fees numeric(12,2) not null default 0,
  shipping numeric(12,2) not null default 0,
  other_costs numeric(12,2) not null default 0,
  cost numeric(12,2) not null default 0,
  profit numeric(12,2) not null default 0,
  order_ref text default '',
  created_at timestamptz not null default now()
);

alter table public.cards enable row level security;
alter table public.sales enable row level security;

drop policy if exists "Users manage their own cards" on public.cards;
create policy "Users manage their own cards" on public.cards
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their own sales" on public.sales;
create policy "Users manage their own sales" on public.sales
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Private bucket. The app creates short-lived signed URLs to display photos.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('card-photos', 'card-photos', false, 10485760, array['image/jpeg','image/png','image/webp','image/heic'])
on conflict (id) do nothing;

drop policy if exists "Users upload their own card photos" on storage.objects;
create policy "Users upload their own card photos" on storage.objects
for insert to authenticated
with check (bucket_id = 'card-photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users read their own card photos" on storage.objects;
create policy "Users read their own card photos" on storage.objects
for select to authenticated
using (bucket_id = 'card-photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users delete their own card photos" on storage.objects;
create policy "Users delete their own card photos" on storage.objects
for delete to authenticated
using (bucket_id = 'card-photos' and (storage.foldername(name))[1] = auth.uid()::text);
