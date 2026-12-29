# YasYas Grammaire Champion

Jeu éducatif de grammaire pour les élèves de CM2, créé par Yassine Filali.

## Fonctionnalités
- 6 mondes et 18 questions de grammaire avec corrections.
- Profils élèves avec pseudo et progression individuelle.
- Pièces, étoiles, niveaux et classement local.
- Espace enseignant protégé par un code initial `YAS2026`.
- Tableau de bord local et export CSV des résultats.
- Sons générés par le navigateur (activation/désactivation).
- Diplôme final imprimable ou enregistrable en PDF après les 6 mondes.
- Sauvegarde automatique dans le navigateur (`localStorage`).

## Déploiement sur Vercel
Le projet est un site statique : `index.html` doit être à la racine du dépôt GitHub. Dans Vercel, importer le dépôt et déployer sans commande de build ni dossier de sortie spécifique.

## Important : stockage et classement
Cette version ne nécessite aucun serveur, mais les profils, résultats et le classement sont enregistrés uniquement dans le navigateur et l'appareil utilisés. Ils ne sont pas partagés entre élèves, appareils ou classes. Pour un classement réellement commun et un tableau enseignant centralisé, il faudra connecter une base de données (par exemple Supabase) et configurer ses clés/secrets dans Vercel.

Le code enseignant initial `YAS2026` est une protection simple côté navigateur, pas une authentification sécurisée. Changez-le avant une utilisation réelle en classe. Les élèves ne doivent pas saisir d'informations personnelles sensibles.
