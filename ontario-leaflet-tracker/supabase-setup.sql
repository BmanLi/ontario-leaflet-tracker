-- ============================================================
-- Ontario Leaflet Tracker — Supabase Setup
-- Run this entire script in your Supabase SQL Editor
-- (Dashboard → SQL Editor → New Query → Paste → Run)
-- ============================================================

-- Teams
create table teams (
  id    uuid default gen_random_uuid() primary key,
  name  text not null,
  color text not null,
  created_at timestamptz default now()
);

-- Zones (streets and areas drawn on the map)
create table zones (
  id         uuid default gen_random_uuid() primary key,
  type       text not null,              -- 'street' or 'area'
  path       jsonb not null,             -- [{lat, lng}, ...]
  label      text not null,
  team_id    uuid references teams(id) on delete set null,
  status     text default 'planned',     -- 'planned' | 'in-progress' | 'completed'
  notes      text default '',
  created_at timestamptz default now()
);

-- Pins (dropped by field workers at specific locations)
create table pins (
  id         uuid default gen_random_uuid() primary key,
  lat        float not null,
  lng        float not null,
  label      text default '',
  notes      text default '',
  team_id    uuid references teams(id) on delete set null,
  created_at timestamptz default now()
);

-- ── Open access (no login required) ──────────────────────────
alter table teams enable row level security;
alter table zones  enable row level security;
alter table pins   enable row level security;

create policy "open" on teams for all using (true) with check (true);
create policy "open" on zones  for all using (true) with check (true);
create policy "open" on pins   for all using (true) with check (true);

-- ── Enable real-time sync ────────────────────────────────────
alter publication supabase_realtime add table teams;
alter publication supabase_realtime add table zones;
alter publication supabase_realtime add table pins;

-- ── Default teams ────────────────────────────────────────────
insert into teams (name, color) values
  ('Team Blue',   '#2563EB'),
  ('Team Red',    '#DC2626'),
  ('Team Green',  '#16A34A'),
  ('Team Orange', '#EA580C');
