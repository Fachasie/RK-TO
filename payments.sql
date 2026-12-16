-- Info pembayaran per game. Web hanya bisa MEMBACA; ubah lewat Supabase > Table Editor.
create table if not exists payments (
  game_id uuid primary key references games(id),
  game text not null,
  rekening text not null default '',
  group_link text not null default ''
);
alter table payments enable row level security;
revoke all on payments from anon, authenticated;
grant select on payments to anon;
drop policy if exists baca on payments;
create policy baca on payments for select to anon using (true);
insert into payments (game_id, game) select id, name from games on conflict do nothing;
