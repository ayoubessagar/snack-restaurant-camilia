-- Run this in Supabase SQL Editor for the Camilia live order dashboard.
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  table_number integer not null check (table_number between 1 and 20),
  customer_name text not null,
  items jsonb not null,
  notes text,
  status text not null default 'nouvelle',
  created_at timestamptz not null default now()
);
alter table public.orders enable row level security;
drop policy if exists "Public can submit orders" on public.orders;
create policy "Public can submit orders" on public.orders
  for insert to anon, authenticated with check (table_number between 1 and 20);
drop policy if exists "Authenticated staff can read orders" on public.orders;
create policy "Authenticated staff can read orders" on public.orders
  for select to authenticated using (true);
drop policy if exists "Authenticated staff can update orders" on public.orders;
create policy "Authenticated staff can update orders" on public.orders
  for update to authenticated using (true) with check (true);
-- In Supabase Dashboard, enable Realtime for public.orders (Database > Replication).
-- Create the staff login in Authentication > Users.
