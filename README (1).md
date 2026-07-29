# BTP Smart · Cockpit Chantier

Application de suivi de chantiers de construction (multi-projets : Villa F et
les prochains à venir) : budget, matériaux, planning (Gantt), contrôles
qualité, terrain, notes de chantier.

- Une seule page HTML (aucun serveur requis pour l'affichage)
- Multi-chantiers avec synchronisation cloud (Supabase) + connexion par compte
- Cache local (navigateur) en secours si hors-ligne

## Développement local
Ouvrez `index.html` dans un navigateur, ou :

```bash
npx serve .
```

## Déploiement
Déployé automatiquement sur Vercel à chaque push sur `main`.

## Comptes
Connexion avec le même compte que l'application du poulailler du monastère
(même projet Supabase, tables séparées).
