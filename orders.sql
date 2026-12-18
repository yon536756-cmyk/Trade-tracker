-- OrderFlow table. Run once in Supabase > SQL Editor.
do $$ begin
  create table if not exists public.of_records(
    user_id uuid not null default auth.uid() references auth.users on delete cascade,
    kind text not null,
    id text not null,
    data jsonb not null,
    updated_at timestamptz not null default now(),
    primary key(user_id,kind,id));
  alter table public.of_records enable row level security;
  drop policy if exists "own records" on public.of_records;
  create policy "own records" on public.of_records for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
  grant select,insert,update,delete on public.of_records to authenticated;
end $$;
