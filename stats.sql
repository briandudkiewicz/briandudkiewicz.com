-- stats.sql — viewership stats for briandudkiewicz.com
--
-- Run ONCE in the Supabase SQL Editor (Brian's project, ref
-- frhrguxrhbbeqiikmvha). Safe to re-run: every statement is guarded.
--
-- Creates the page_views table. The public site sends one anonymous row
-- per page load and per production opened; the admin's Stats view reads
-- the rows back. Security model:
--   * the anon (public) role can INSERT rows and nothing else — visitors
--     can record a view but can never read anyone's data back;
--   * SELECT is limited to signed-in users whose email is one of the two
--     admin accounts, the same check the other tables use.

create table if not exists public.page_views (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  path       text,
  slug       text,
  referrer   text,
  country    text,
  city       text
);

alter table public.page_views enable row level security;

grant insert on public.page_views to anon;
grant select on public.page_views to authenticated;

drop policy if exists "page_views: anyone can record a view" on public.page_views;
create policy "page_views: anyone can record a view"
  on public.page_views for insert to anon
  with check (true);

drop policy if exists "page_views: admins can read" on public.page_views;
create policy "page_views: admins can read"
  on public.page_views for select to authenticated
  using ((auth.jwt() ->> 'email') in ('brian.dudkiewicz@gmail.com', 'acmyers@gmail.com'));
