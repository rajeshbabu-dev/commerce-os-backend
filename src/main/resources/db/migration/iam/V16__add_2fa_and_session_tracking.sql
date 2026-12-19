-- =============================================================================
-- Migration V16: 2FA Authentication & Active User Sessions
-- =============================================================================

ALTER TABLE iam.users
ADD COLUMN IF NOT EXISTS is_two_factor_enabled BOOLEAN NOT NULL DEFAULT FALSE,
ADD COLUMN IF NOT EXISTS two_factor_secret VARCHAR(255),
ADD COLUMN IF NOT EXISTS backup_codes TEXT;

CREATE TABLE IF NOT EXISTS iam.user_sessions (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id        UUID NOT NULL REFERENCES iam.users(id) ON DELETE CASCADE,
    refresh_token  VARCHAR(512) NOT NULL UNIQUE,
    ip_address     VARCHAR(50),
    user_agent     VARCHAR(255),
    device_info    VARCHAR(100),
    is_revoked     BOOLEAN NOT NULL DEFAULT FALSE,
    last_active_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at     TIMESTAMP NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_sessions_user ON iam.user_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_user_sessions_token ON iam.user_sessions(refresh_token);
