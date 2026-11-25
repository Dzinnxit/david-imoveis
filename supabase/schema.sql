create table if not exists public.admins (id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.leads (id uuid primary key default gen_random_uuid(), created_at timestamptz default now(), name text not null, phone text not null, city text not null, income numeric, entry numeric, fgts text, source text, consent_at timestamptz, stage text not null default 'Novo', notes text default '', follow_up date, commission numeric default 0);
create table if not exists public.properties (id uuid primary key default gen_random_uuid(), created_at timestamptz default now(), title text not null, city text not null, price numeric not null check(price>=0), notes text default '');
create table if not exists public.visits (id uuid primary key default gen_random_uuid(), created_at timestamptz default now(), title text not null, visit_at timestamptz not null, notes text default '');
alter table public.admins enable row level security;
create policy "own admin" on public.admins for select to authenticated using (id=auth.uid());
create or replace function public.is_admin() returns boolean language sql stable security invoker set search_path='' as $$select exists(select 1 from public.admins where id=auth.uid())$$;
alter table public.leads enable row level security;
alter table public.properties enable row level security;
alter table public.visits enable row level security;
create policy "admin leads" on public.leads for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin properties" on public.properties for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin visits" on public.visits for all to authenticated using (public.is_admin()) with check (public.is_admin());
-- Depois de criar seu usuário em Authentication > Users, execute separadamente:
-- insert into public.admins(id) values ('UUID_DO_USUARIO');
