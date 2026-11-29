-- Mes comptes — table de synchronisation entre appareils.
-- À exécuter une fois dans Supabase : SQL Editor → New query → coller → Run.
-- Le script peut être relancé sans risque.

-- Une ligne par utilisateur : tout l'état de l'app (comptes, catégories, opérations) en JSON.
create table if not exists public.mes_comptes (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

-- Sécurité : chacun ne voit et ne modifie que sa propre ligne.
alter table public.mes_comptes enable row level security;

drop policy if exists "mes_comptes lecture"      on public.mes_comptes;
drop policy if exists "mes_comptes ajout"        on public.mes_comptes;
drop policy if exists "mes_comptes modification" on public.mes_comptes;
drop policy if exists "mes_comptes suppression"  on public.mes_comptes;

create policy "mes_comptes lecture" on public.mes_comptes
  for select to authenticated using (user_id = auth.uid());
create policy "mes_comptes ajout" on public.mes_comptes
  for insert to authenticated with check (user_id = auth.uid());
create policy "mes_comptes modification" on public.mes_comptes
  for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "mes_comptes suppression" on public.mes_comptes
  for delete to authenticated using (user_id = auth.uid());

-- Accès par l'API pour les utilisateurs connectés uniquement (jamais en anonyme).
revoke all on public.mes_comptes from anon;
grant select, insert, update, delete on public.mes_comptes to authenticated;

-- Mises à jour en direct : un changement sur le téléphone arrive sur l'ordinateur sans recharger.
do $$
begin
  alter publication supabase_realtime add table public.mes_comptes;
exception when duplicate_object then null;
end $$;
