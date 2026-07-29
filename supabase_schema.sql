-- Schéma appliqué sur le projet Supabase "Carnet Poulailler Monastere"
-- (rtcnggurwwvanplkbygm) pour héberger le multi-chantiers de Villa F & co.
-- Déjà appliqué en base — ce fichier est fourni pour référence / documentation.

create table public.chantiers (
  id uuid primary key default gen_random_uuid(),
  nom text not null,
  slug text not null unique,
  adresse text,
  surface_m2 numeric,
  statut text not null default 'en_cours' check (statut = any (array['etude','en_cours','termine','suspendu'])),
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  data jsonb not null default '{}'::jsonb
);

-- RLS : lecture pour tout utilisateur connecté, écriture pour admin/utilisateur,
-- suppression réservée à admin. Journal d'activité relié à activity_log existant.
-- (voir migration complète appliquée : create_chantiers_multi_projets)
