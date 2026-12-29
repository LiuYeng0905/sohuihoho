-- Sổ Hụi: schema used by the static web app.
create table if not exists public.app_records (
  user_id uuid not null references auth.users(id) on delete cascade,
  id text not null,
  record_type text not null check (record_type in ('m','d','h','p','c')),
  data jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create index if not exists app_records_user_type_idx
  on public.app_records (user_id, record_type);

alter table public.app_records enable row level security;

drop policy if exists "Users can read their own records" on public.app_records;
create policy "Users can read their own records"
  on public.app_records for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert their own records" on public.app_records;
create policy "Users can insert their own records"
  on public.app_records for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own records" on public.app_records;
create policy "Users can update their own records"
  on public.app_records for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete their own records" on public.app_records;
create policy "Users can delete their own records"
  on public.app_records for delete to authenticated
  using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.app_records to authenticated;

-- Enable Postgres Changes for live updates, without failing if already enabled.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'app_records'
  ) then
    alter publication supabase_realtime add table public.app_records;
  end if;
end
$$;
