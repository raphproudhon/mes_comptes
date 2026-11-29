// Configuration Supabase — projet dédié à l'app (« raphproudhon's bank account »).
//
// Ces deux valeurs sont PUBLIQUES par conception : la clé "publishable" est faite
// pour vivre dans le navigateur. Ce qui protège les données, c'est le RLS activé
// sur la table mes_comptes (voir supabase.sql) : chacun ne lit et n'écrit que sa ligne.
//
// ⚠️ NE JAMAIS mettre ici la clé "secret" (sb_secret_…) ni "service_role" :
// elles donnent un accès total à la base.

export const SUPABASE_URL = "https://jdvkkvxvxibnehezpdwd.supabase.co";
export const SUPABASE_ANON_KEY = "sb_publishable_Y3b8211EwyBPxMSNimzmEQ_2nsBVxf9";
