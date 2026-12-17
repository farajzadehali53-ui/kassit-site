-- Kassit Electronic — migration 002 (additive only): server-side admin sessions so logout can really revoke a login.
CREATE TABLE IF NOT EXISTS admin_sessions (sid TEXT PRIMARY KEY, created_at INTEGER NOT NULL, expires_at INTEGER NOT NULL, revoked_at INTEGER);
CREATE INDEX IF NOT EXISTS idx_as_exp ON admin_sessions(expires_at);
