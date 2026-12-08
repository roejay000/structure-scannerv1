-- Structure Scanner V7 cloud persistence
-- Run this entire script in Supabase SQL Editor as project owner.
create table if not exists public.scanner_accounts (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{"balance":25000,"trades":[],"auto":false,"lastSignals":{}}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.scanner_accounts enable row level security;
drop policy if exists "Users can read own scanner account" on public.scanner_accounts;
drop policy if exists "Users can insert own scanner account" on public.scanner_accounts;
drop policy if exists "Users can update own scanner account" on public.scanner_accounts;
create policy "Users can read own scanner account" on public.scanner_accounts for select to authenticated using (auth.uid() = user_id);
create policy "Users can insert own scanner account" on public.scanner_accounts for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can update own scanner account" on public.scanner_accounts for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.scanner_accounts to authenticated;
