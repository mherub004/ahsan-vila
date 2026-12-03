-- Security hardening: the event-trigger function is an internal DDL hook.
-- It must not be callable through the exposed PostgREST RPC surface.
-- The event trigger "ensure_rls" is owned by postgres and remains installed.
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable()
  FROM PUBLIC, anon, authenticated, service_role;

-- Do not grant EXECUTE to application roles here. The function is invoked
-- by the PostgreSQL event trigger, not by application RPC clients.
