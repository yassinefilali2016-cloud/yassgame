# YasYas Grammaire Champion

Jeu éducatif CM2 statique, compatible avec Vercel. Il comprend 6 mondes, profils élèves, progression, sons, diplôme imprimable, classement et tableau enseignant.

## Déploiement Vercel

1. Dépose `index.html`, `supabase-config.js` et `supabase-schema.sql` à la racine du dépôt GitHub.
2. Vercel sert le site comme site statique : aucun build command ni output directory n'est nécessaire.
3. Pour activer les données partagées entre appareils, configure Supabase (étapes ci-dessous), puis commit les fichiers.

## Activer la base de données Supabase

1. Crée un projet sur https://supabase.com/.
2. Dans le projet, ouvre **SQL Editor** puis **New query**.
3. Copie-colle tout le contenu de `supabase-schema.sql`, puis clique sur **Run**.
4. Ouvre **Project Settings > API** (ou **API Keys** selon l'interface).
5. Copie le **Project URL** et la clé **anon/public** (ou **Publishable key** si Supabase affiche les nouvelles clés).
6. Le fichier `supabase-config.js` de cette archive est déjà configuré avec le Project URL et la Publishable key fournis.
7. Envoie les trois fichiers du jeu (`index.html`, `supabase-config.js`, `supabase-schema.sql`) à la racine du dépôt GitHub. Vercel redéploiera automatiquement.
8. Ouvre le site et crée un pseudo de test. Vérifie ensuite dans Supabase > Table Editor > `game_players` que le joueur apparaît. Ouvre le site sur un autre appareil : le classement doit se synchroniser.

### Sécurité importante

- Dans le navigateur, utilise exclusivement la clé **anon/public** ou **Publishable**. Ne mets JAMAIS la clé `service_role` ou `secret` dans `supabase-config.js`.
- Cette version est un prototype scolaire sans comptes individuels : le pseudo et les scores sont publics et les règles SQL permettent aux visiteurs de lire et modifier les données de jeu. Un élève pourrait falsifier son score. Pour un usage réel en classe, la prochaine étape est d'ajouter une authentification et des règles RLS plus strictes, ainsi qu'un vrai compte enseignant.
- Le code enseignant `YAS2026` est uniquement une barrière d'interface, pas une sécurité. Ne l'utilise pas pour protéger des données sensibles.

## Fonctionnement hors ligne / sans configuration

Tant que `supabase-config.js` contient les valeurs `COLLE_ICI...`, le jeu continue de fonctionner avec `localStorage` sur l'appareil. Dès que Supabase est configuré, les profils et scores sont synchronisés en ligne ; le classement et le tableau enseignant lisent les données partagées.
