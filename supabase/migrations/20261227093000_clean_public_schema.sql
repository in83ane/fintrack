-- Keep the public API schema limited to relations used by the application.
-- Verified before this migration: portfolio_snapshots has no rows and no runtime references.

DROP TABLE IF EXISTS public.portfolio_snapshots;

-- RLS remains the primary authorization layer.  Removing anon's table and
-- sequence grants ensures an unauthenticated request cannot reach a relation
-- even if a future policy is accidentally added too broadly.
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM anon;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM anon;

-- Keep this baseline for tables and sequences introduced by future migrations.
ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES FROM anon;
ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON SEQUENCES FROM anon;
