-- SERVER 1249 TRANSFER CENTER
-- Run this in Supabase SQL Editor after creating a project.

create table if not exists public.transfer_applications (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  player_name text not null,
  current_server text not null,
  current_alliance text,
  preferred_alliance text,
  total_hero_power text not null,
  main_march_power text,
  kills_millions numeric,
  profession_level text,
  troop_types text[] not null default '{}',
  activity text,
  notes text,
  language text not null default 'en'
);

alter table public.transfer_applications enable row level security;

-- Anyone can submit an application. Public visitors cannot read or edit applications.
drop policy if exists "Anyone can submit transfer applications" on public.transfer_applications;
create policy "Anyone can submit transfer applications"
on public.transfer_applications for insert
to anon, authenticated
with check (true);

-- Admin access is granted only to user IDs listed in this table.
create table if not exists public.transfer_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.transfer_admins enable row level security;

drop policy if exists "Admins can read their own admin record" on public.transfer_admins;
create policy "Admins can read their own admin record"
on public.transfer_admins for select
to authenticated
using (user_id = auth.uid());

drop policy if exists "Authorized admins can read applications" on public.transfer_applications;
create policy "Authorized admins can read applications"
on public.transfer_applications for select
to authenticated
using (exists (
  select 1 from public.transfer_admins a where a.user_id = auth.uid()
));

-- After creating the admin user in Supabase Authentication, run this
-- with that user's UUID:
-- insert into public.transfer_admins (user_id) values ('PASTE-AUTH-USER-UUID-HERE');
