# Mes comptes

Web app personnelle pour suivre ses comptes, ses dépenses et ses budgets.

Un seul fichier HTML, sans build. Les données sont enregistrées dans le navigateur (`localStorage`) et, si l'on se connecte, **synchronisées entre appareils** (ordinateur, téléphone) via Supabase.

## Fonctionnalités

- **Tableau de bord** : solde total, revenus, dépenses et épargne du mois, comparaison au mois précédent, graphique sur 12 mois, dépenses par catégorie.
- **Opérations** : dépenses, revenus, virements entre comptes ; recherche et filtres ; catégorie reprise automatiquement d'après le libellé.
- **Budgets** : plafond mensuel par catégorie avec suivi du dépassement.
- **Opérations récurrentes** : chaque semaine, mois ou année (loyer, salaire, abonnements, virement d'épargne). Les échéances sont ajoutées automatiquement à l'ouverture de l'app, y compris celles manquées ; une modification ne touche que les échéances à venir.
- **Objectifs d'épargne** : montant visé et date facultative ; suivi par le solde d'un compte (livret dédié) ou à la main (Ajouter / Retirer). L'app calcule ce qu'il faut mettre de côté chaque mois et, si des virements récurrents alimentent le compte, la date à laquelle l'objectif sera atteint.
- **Comptes multiples** : courant, épargne, espèces, carte, investissement.
- **Graphiques par compte** (clic sur un compte) : évolution du solde, entrées et sorties par mois, dépenses par catégorie, sur 6 mois, 1 an ou 2 ans ; infobulles au survol ou au toucher, tableau des chiffres.
- **Import de relevés bancaires CSV** (séparateur `;` ou `,`, montant ou débit/crédit, dates JJ/MM/AAAA ou AAAA-MM-JJ), doublons ignorés.
- **Synchronisation entre appareils** : connexion par email + mot de passe ou par lien magique, mises à jour en direct, fonctionne hors ligne.
- **Sauvegarde / restauration JSON**, export CSV, thème clair/sombre.

## Utilisation

- En local : ouvrir `index.html` dans un navigateur (la synchronisation demande un serveur, par ex. `python3 -m http.server`).
- En ligne : *Settings → Pages → Deploy from a branch → `main` / root*.

Sans connexion, les données restent propres à chaque navigateur. Pour les retrouver partout, se connecter dans **Réglages → Synchronisation** avec la même adresse email sur chaque appareil.

## Synchronisation — mise en route (une seule fois)

L'app a son propre projet Supabase (adresse et clé publique dans `config.js`).

1. **Créer la table** : Supabase → **SQL Editor** → **New query** → coller le contenu de [`supabase.sql`](supabase.sql) → **Run**.
2. **Autoriser l'adresse du site** : **Authentication → URL Configuration** → mettre l'adresse où l'app est en ligne (`https://raphproudhon.github.io/mes_comptes/`) dans **Site URL** et dans **Redirect URLs**.
3. **Créer son compte** : **Authentication → Users → Add user → Create new user**, avec son email et **Auto Confirm User** coché. L'app ne crée jamais de compte elle-même.
4. Ouvrir l'app → **Réglages** → email + mot de passe → **Se connecter**. Sans mot de passe (ou en cas d'oubli) : **Recevoir un lien par email**, cliquer dessus **sur l'appareil à connecter**, puis **Changer le mot de passe**. La connexion est mémorisée sur chaque appareil.

Seuls les comptes créés à l'étape 3 peuvent se connecter.

### Fonctionnement

- Chaque utilisateur a une ligne dans la table `mes_comptes` contenant tout son état en JSON ; le RLS empêche quiconque d'autre de la lire.
- Chaque modification est enregistrée localement puis envoyée ~1 s plus tard ; les autres appareils la reçoivent en direct (Supabase Realtime), ou au retour sur l'onglet.
- Hors ligne, les modifications s'accumulent et partent au retour du réseau.
- Si deux appareils ont modifié les données pendant une coupure, **la version la plus récente l'emporte**.
- À la première connexion d'un appareil qui a déjà des données, l'app demande lesquelles garder.
- Les opérations récurrentes ont un identifiant déterministe (règle + date) : deux appareils qui génèrent la même échéance produisent la même opération, jamais un doublon. Connecté, l'app récupère d'abord la version en ligne avant de les générer.

## Structure

```
index.html    l'application (HTML, CSS et JS)
config.js     adresse et clé publique (publishable) du projet Supabase
supabase.sql  table et règles de sécurité de la synchronisation
fonts/        polices Inter et Space Grotesk, servies localement
robots.txt    exclut le site des moteurs de recherche
```
