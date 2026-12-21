-- Skema Database Supabase untuk Saku Pribadi (PWA)
-- Jalankan seluruh skrip ini di menu SQL Editor pada dashboard Supabase Anda.

create table if not exists public.expenses (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  amount numeric not null check (amount >= 0),
  category text not null,
  method text not null,
  date date not null,
  note text default '',
  deleted boolean not null default false,
  updated_at timestamptz not null default now()
);

create table if not exists public.price_catalog (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  price numeric not null check (price >= 0),
  store text default '',
  date date not null,
  deleted boolean not null default false,
  updated_at timestamptz not null default now()
);

create table if not exists public.user_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  monthly_budget numeric not null default 1500000,
  updated_at timestamptz not null default now()
);

-- Indeks untuk query cepat per pengguna & tanggal
create index if not exists idx_expenses_user_date on public.expenses (user_id, date desc);
create index if not exists idx_price_catalog_user_name on public.price_catalog (user_id, name);

-- Aktifkan Row Level Security (RLS) agar data pribadi aman per akun
alter table public.expenses enable row level security;
alter table public.price_catalog enable row level security;
alter table public.user_settings enable row level security;

-- Policy tabel expenses
drop policy if exists "expenses_owner_all" on public.expenses;
create policy "expenses_owner_all" on public.expenses
  for all using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Policy tabel price_catalog
drop policy if exists "price_catalog_owner_all" on public.price_catalog;
create policy "price_catalog_owner_all" on public.price_catalog
  for all using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Policy tabel user_settings
drop policy if exists "user_settings_owner_all" on public.user_settings;
create policy "user_settings_owner_all" on public.user_settings
  for all using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
