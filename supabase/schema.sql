-- Servis takip veritabanı
-- Supabase panelinde: SQL Editor > New query > bu dosyanın tamamını yapıştırıp Run.

create table if not exists public.stations (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.tickets (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Güncellenme zamanını otomatik tut
create or replace function public.touch_updated_at() returns trigger
language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

drop trigger if exists stations_touch on public.stations;
create trigger stations_touch before update on public.stations
  for each row execute function public.touch_updated_at();
drop trigger if exists tickets_touch on public.tickets;
create trigger tickets_touch before update on public.tickets
  for each row execute function public.touch_updated_at();

-- API erişimi: sadece giriş yapmış kullanıcılara (anonim erişim yok)
revoke all on public.stations, public.tickets from anon;
grant select, insert, update, delete on public.stations, public.tickets to authenticated;

-- Satır güvenliği: sadece giriş yapmış kullanıcılar okuyup yazabilir
alter table public.stations enable row level security;
alter table public.tickets  enable row level security;

drop policy if exists "giris yapan okur"   on public.stations;
drop policy if exists "giris yapan ekler"  on public.stations;
drop policy if exists "giris yapan gunceller" on public.stations;
drop policy if exists "giris yapan siler"  on public.stations;
create policy "giris yapan okur"      on public.stations for select to authenticated using (true);
create policy "giris yapan ekler"     on public.stations for insert to authenticated with check (true);
create policy "giris yapan gunceller" on public.stations for update to authenticated using (true) with check (true);
create policy "giris yapan siler"     on public.stations for delete to authenticated using (true);

drop policy if exists "giris yapan okur"   on public.tickets;
drop policy if exists "giris yapan ekler"  on public.tickets;
drop policy if exists "giris yapan gunceller" on public.tickets;
drop policy if exists "giris yapan siler"  on public.tickets;
create policy "giris yapan okur"      on public.tickets for select to authenticated using (true);
create policy "giris yapan ekler"     on public.tickets for insert to authenticated with check (true);
create policy "giris yapan gunceller" on public.tickets for update to authenticated using (true) with check (true);
create policy "giris yapan siler"     on public.tickets for delete to authenticated using (true);

-- Canlı güncelleme: bir kullanıcının girdiği kayıt diğerlerinde anında görünsün
alter publication supabase_realtime add table public.stations, public.tickets;
