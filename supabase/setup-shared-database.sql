-- Alrowad Medical: shared database tables for authenticated team members
create table if not exists public.products  (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.ops       (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.expenses  (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.visits    (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.moves     (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.orders    (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.payouts   (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.activity  (id text primary key, data jsonb not null default '{}'::jsonb);
create table if not exists public.settings  (id text primary key, data jsonb not null default '{}'::jsonb);

grant usage on schema public to authenticated;
grant select, insert, update, delete on
  public.products, public.ops, public.expenses, public.visits, public.moves,
  public.orders, public.payouts, public.activity, public.settings
to authenticated;

alter table public.products enable row level security;
alter table public.ops enable row level security;
alter table public.expenses enable row level security;
alter table public.visits enable row level security;
alter table public.moves enable row level security;
alter table public.orders enable row level security;
alter table public.payouts enable row level security;
alter table public.activity enable row level security;
alter table public.settings enable row level security;

drop policy if exists "team_shared_access" on public.products;
create policy "team_shared_access" on public.products for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.ops;
create policy "team_shared_access" on public.ops for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.expenses;
create policy "team_shared_access" on public.expenses for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.visits;
create policy "team_shared_access" on public.visits for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.moves;
create policy "team_shared_access" on public.moves for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.orders;
create policy "team_shared_access" on public.orders for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.payouts;
create policy "team_shared_access" on public.payouts for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.activity;
create policy "team_shared_access" on public.activity for all to authenticated using (true) with check (true);
drop policy if exists "team_shared_access" on public.settings;
create policy "team_shared_access" on public.settings for all to authenticated using (true) with check (true);

do $$
declare t text;
begin
  foreach t in array array['products','ops','expenses','visits','moves','orders','payouts','activity','settings']
  loop
    begin
      execute format('alter publication supabase_realtime add table public.%I', t);
    exception when duplicate_object then
      null;
    end;
  end loop;
end $$;
