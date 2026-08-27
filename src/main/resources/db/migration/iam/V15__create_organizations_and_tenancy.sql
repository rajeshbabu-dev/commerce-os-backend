-- =============================================================================
-- Migration V15: Multi-Tenant Organizations & Store Isolation
-- =============================================================================

CREATE TABLE IF NOT EXISTS iam.organizations (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name        VARCHAR(255) NOT NULL,
    slug        VARCHAR(100) UNIQUE NOT NULL,
    plan        VARCHAR(50) NOT NULL DEFAULT 'ENTERPRISE',
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Insert default organization
INSERT INTO iam.organizations (id, name, slug, plan)
VALUES ('00000000-0000-0000-0000-000000000001', 'CommerceOS Global Store', 'default', 'ENTERPRISE')
ON CONFLICT (slug) DO NOTHING;

-- Add organization_id to users
ALTER TABLE iam.users
ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES iam.organizations(id) ON DELETE SET NULL,
ADD COLUMN IF NOT EXISTS company_name VARCHAR(255);

-- Backfill default organization for existing users
UPDATE iam.users
SET organization_id = '00000000-0000-0000-0000-000000000001',
    company_name = 'CommerceOS Global Store'
WHERE organization_id IS NULL;

CREATE INDEX IF NOT EXISTS idx_users_org_id ON iam.users(organization_id);
