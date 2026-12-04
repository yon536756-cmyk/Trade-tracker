-- הרץ את הקובץ הזה פעם אחת ב־Supabase: SQL Editor ← New query ← הדבק ← Run.
-- יוצר שתי טבלאות, וכל משתמש יכול לקרוא ולכתוב רק את השורות שלו.

create table if not exists public.trades (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.settings (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data    jsonb not null default '{}'::jsonb
);

alter table public.trades   enable row level security;
alter table public.settings enable row level security;

drop policy if exists "own trades" on public.trades;
create policy "own trades" on public.trades
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own settings" on public.settings;
create policy "own settings" on public.settings
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

grant select, insert, update, delete on public.trades, public.settings to authenticated;
