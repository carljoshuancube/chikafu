-- Chikafu Backstage schema (Neon project "chikafu", database neondb)
create table public.admins(user_id text primary key, email text, added_at timestamptz default now());
create table public.cms(key text primary key, type text not null, data jsonb not null default '{}', deleted boolean not null default false, updated_at timestamptz default now(), updated_by text default auth.user_id());
create function public.is_admin() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from public.admins where user_id=auth.user_id()) $$;
create function public.claim_admin() returns boolean language plpgsql security definer set search_path=public as $$ begin if auth.user_id() is null then return false; end if; if exists(select 1 from public.admins) then return exists(select 1 from public.admins where user_id=auth.user_id()); end if; insert into public.admins(user_id) values(auth.user_id()) on conflict do nothing; return true; end $$;
alter table public.cms enable row level security;
alter table public.admins enable row level security;
create policy cms_read on public.cms for select to anonymous, authenticated using (true);
create policy cms_ins on public.cms for insert to authenticated with check (public.is_admin());
create policy cms_upd on public.cms for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy cms_del on public.cms for delete to authenticated using (public.is_admin());
create policy admins_self on public.admins for select to authenticated using (user_id=auth.user_id());
grant usage on schema public to anonymous;
grant select on public.cms to anonymous;
grant execute on function public.is_admin() to anonymous, authenticated;
grant execute on function public.claim_admin() to authenticated;
