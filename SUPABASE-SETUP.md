# Camilia live order dashboard setup

1. Create a free project at https://supabase.com/.
2. Open SQL Editor and run the contents of `supabase-orders.sql`.
3. In Project Settings > API, copy the Project URL and the public anon key.
4. Put those two values in `supabase-config.js`. Do not use the service_role key.
5. In Authentication > Users, create the restaurant staff login.
6. Enable Realtime for the `public.orders` table (Database > Replication).
7. After GitHub Pages deploys, open `/admin.html` and sign in.

The customer menu sends orders to WhatsApp and, when Supabase is configured, also saves them to the shared dashboard. Until steps 1–6 are completed, the dashboard is not live.
