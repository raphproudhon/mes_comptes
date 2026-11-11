# Synchro PC / téléphone — travail en cours (non testé)

Fait (dans `index.html`) :
- Connexion par lien magique via le projet Supabase de l'espace client.
- Synchro auto : copie locale + ligne `mes_comptes` par utilisateur, la version la plus récente gagne, en direct (Realtime).
- Pastille d'état dans l'en-tête, carte « Synchronisation » dans Réglages.

Reste à faire :
- `config.js` (URL + clé anon Supabase, comme `espace-client/config.js` du portfolio).
- `supabase.sql` : table `mes_comptes` (user_id, data jsonb, updated_at) + RLS `user_id = auth.uid()` + publication realtime.
- Ajouter l'URL du site dans Supabase → Authentication → Redirect URLs.
- Tester la synchro entre deux navigateurs (Supabase simulé), puis fusionner dans `main`.
