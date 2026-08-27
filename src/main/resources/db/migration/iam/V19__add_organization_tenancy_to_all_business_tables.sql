-- =============================================================================
-- Migration V19: Add Organization Tenancy to All Business Tables
-- =============================================================================

-- Ensure Default Organization exists
INSERT INTO iam.organizations (id, name, slug, plan)
VALUES ('00000000-0000-0000-0000-000000000001', 'CommerceOS Global Store', 'default', 'ENTERPRISE')
ON CONFLICT (slug) DO NOTHING;

-- 1. Inventory Products
ALTER TABLE inventory.products
ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES iam.organizations(id) ON DELETE CASCADE;

UPDATE inventory.products
SET organization_id = '00000000-0000-0000-0000-000000000001'
WHERE organization_id IS NULL;

CREATE INDEX IF NOT EXISTS idx_products_org_id ON inventory.products(organization_id);

-- 2. Suppliers
ALTER TABLE supplier.suppliers
ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES iam.organizations(id) ON DELETE CASCADE;

UPDATE supplier.suppliers
SET organization_id = '00000000-0000-0000-0000-000000000001'
WHERE organization_id IS NULL;

CREATE INDEX IF NOT EXISTS idx_suppliers_org_id ON supplier.suppliers(organization_id);

-- 3. Purchase Orders
ALTER TABLE procurement.purchase_orders
ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES iam.organizations(id) ON DELETE CASCADE;

UPDATE procurement.purchase_orders
SET organization_id = '00000000-0000-0000-0000-000000000001'
WHERE organization_id IS NULL;

CREATE INDEX IF NOT EXISTS idx_purchase_orders_org_id ON procurement.purchase_orders(organization_id);

-- 4. Recommendations
ALTER TABLE recommendation.purchase_recommendations
ADD COLUMN IF NOT EXISTS organization_id UUID REFERENCES iam.organizations(id) ON DELETE CASCADE;

UPDATE recommendation.purchase_recommendations
SET organization_id = '00000000-0000-0000-0000-000000000001'
WHERE organization_id IS NULL;

CREATE INDEX IF NOT EXISTS idx_recommendations_org_id ON recommendation.purchase_recommendations(organization_id);
