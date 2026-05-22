-- Run this in your Supabase SQL Editor
-- Go to: supabase.com → your project → SQL Editor → New Query → paste this → Run

-- BOOKINGS TABLE
create table if not exists bookings (
  id           bigserial primary key,
  date         date not null,
  slot_index   smallint not null check (slot_index between 0 and 8),
  name         text not null,
  phone        text not null,
  email        text,
  created_at   timestamptz default now()
);

-- Index for fast date lookups
create index if not exists bookings_date_idx on bookings(date);

-- MESSAGES TABLE
create table if not exists messages (
  id          bigserial primary key,
  target      text not null default 'all',
  body        text not null,
  created_at  timestamptz default now()
);

-- Allow anyone to read bookings (to see availability)
alter table bookings enable row level security;
create policy "Anyone can read bookings"
  on bookings for select using (true);
create policy "Anyone can insert bookings"
  on bookings for insert with check (true);

-- Allow anyone to read messages
alter table messages enable row level security;
create policy "Anyone can read messages"
  on messages for select using (true);
create policy "Anyone can insert messages"
  on messages for insert with check (true);

-- Enable real-time on bookings
alter publication supabase_realtime add table bookings;
