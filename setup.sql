-- Jalankan sekali di Supabase: SQL Editor > New query > Run
create table games (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  fee int not null default 0 check (fee >= 0),
  pack int not null default 0 check (pack >= 0)
);
create table events (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references games(id),
  date date not null,
  fee int not null check (fee >= 0),
  pack int not null check (pack >= 0),
  unique (game_id, date)
);
create table entries (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references events(id),
  name text not null,
  fee_paid boolean not null default false,
  packs int not null default 0 check (packs >= 0),
  pack_paid boolean not null default false,
  method text not null default '',
  deleted boolean not null default false,
  created_at timestamptz not null default now()
);
insert into games (name, fee, pack) values
  ('Riftbound', 50000, 100000), ('Pokemon', 50000, 100000), ('Marvel', 50000, 100000);

-- Tanpa login: siapa pun yang punya link bisa lihat, tambah, dan ubah.
-- Hapus permanen sengaja tidak diizinkan.
alter table games enable row level security;
alter table events enable row level security;
alter table entries enable row level security;
grant select, insert, update on games, events, entries to anon;
create policy baca on games for select to anon using (true);
create policy tambah on games for insert to anon with check (true);
create policy ubah on games for update to anon using (true) with check (true);
create policy baca on events for select to anon using (true);
create policy tambah on events for insert to anon with check (true);
create policy ubah on events for update to anon using (true) with check (true);
create policy baca on entries for select to anon using (true);
create policy tambah on entries for insert to anon with check (true);
create policy ubah on entries for update to anon using (true) with check (true);
