-- =============================================================================
-- Migration V17: Enterprise Audit Logging
-- =============================================================================

CREATE TABLE IF NOT EXISTS analytics.audit_logs (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID,
    user_id       UUID,
    username      VARCHAR(100) NOT NULL,
    action        VARCHAR(50) NOT NULL,
    entity_name   VARCHAR(100) NOT NULL,
    entity_id     VARCHAR(100) NOT NULL,
    old_value     TEXT,
    new_value     TEXT,
    ip_address    VARCHAR(50),
    user_agent    VARCHAR(255),
    created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_audit_logs_time ON analytics.audit_logs(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_audit_logs_entity ON analytics.audit_logs(entity_name, entity_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_user ON analytics.audit_logs(user_id);
