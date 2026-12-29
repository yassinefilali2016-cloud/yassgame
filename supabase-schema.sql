-- YasYas Grammaire Champion — schéma Supabase
-- À exécuter dans Supabase > SQL Editor > New query.
create table if not exists public.game_players (
  id text primary key,
  nickname text not null,
  coins integer not null default 0,
  stars integer not null default 0,
  done integer[] not null default '{}',
  best jsonb not null default '{}'::jsonb,
  history jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists game_players_leaderboard_idx
  on public.game_players (stars desc, coins desc);

alter table public.game_players enable row level security;

-- Jeu public sans compte : lecture du classement et sauvegarde des résultats.
-- Ne place JAMAIS la clé service_role dans le navigateur.
drop policy if exists "Public can read leaderboard" on public.game_players;
create policy "Public can read leaderboard"
  on public.game_players for select to anon, authenticated using (true);

drop policy if exists "Public can create player scores" on public.game_players;
create policy "Public can create player scores"
  on public.game_players for insert to anon, authenticated with check (true);

drop policy if exists "Public can update player scores" on public.game_players;
create policy "Public can update player scores"
  on public.game_players for update to anon, authenticated using (true) with check (true);
