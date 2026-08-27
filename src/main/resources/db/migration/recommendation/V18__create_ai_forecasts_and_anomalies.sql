-- =============================================================================
-- Migration V18: AI Demand Forecasts, Anomalies & Simulator Runs
-- =============================================================================

CREATE TABLE IF NOT EXISTS recommendation.demand_forecasts (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id       UUID NOT NULL,
    forecast_days    INTEGER NOT NULL, -- 30, 60, 90
    forecast_demand  INTEGER NOT NULL,
    historical_demand INTEGER NOT NULL,
    trend_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    confidence_score NUMERIC(5, 2) NOT NULL DEFAULT 85.00,
    understock_risk  VARCHAR(20) NOT NULL DEFAULT 'LOW',
    overstock_risk   VARCHAR(20) NOT NULL DEFAULT 'LOW',
    generated_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS recommendation.inventory_anomalies (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id     UUID NOT NULL,
    anomaly_type   VARCHAR(50) NOT NULL, -- DEMAND_SURGE, DEMAND_DROP, STOCK_DEFICIT, IRREGULAR_ADJUSTMENT
    severity       VARCHAR(20) NOT NULL, -- LOW, MEDIUM, HIGH, CRITICAL
    expected_value NUMERIC(10, 2) NOT NULL,
    actual_value   NUMERIC(10, 2) NOT NULL,
    deviation_pct  NUMERIC(6, 2) NOT NULL,
    explanation    TEXT NOT NULL,
    detected_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_forecasts_product ON recommendation.demand_forecasts(product_id);
CREATE INDEX IF NOT EXISTS idx_anomalies_product ON recommendation.inventory_anomalies(product_id);
