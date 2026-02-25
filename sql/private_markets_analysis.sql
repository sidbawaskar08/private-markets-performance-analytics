-- =====================================================
-- PRIVATE MARKETS FUND PERFORMANCE & DATA QUALITY ANALYSIS
-- Author: Siddhesh Bawaskar
-- Tool: PostgreSQL
-- =====================================================

-- 1. TABLE CREATION
CREATE TABLE private_markets_fund_performance (
    fund_name TEXT,
    strategy TEXT,
    vintage_year INT,
    geography TEXT,
    fund_size_usd_mn NUMERIC,
    net_irr_percent NUMERIC,
    dpi NUMERIC,
    tvpi NUMERIC,
    nav_usd_mn NUMERIC,
    fund_status TEXT
);

-- =====================================================
-- 2. STRATEGY LEVEL RISK & RETURN SUMMARY
-- =====================================================

SELECT
    strategy,
    COUNT(*) AS total_funds,
    ROUND(AVG(net_irr_percent), 2) AS average_irr,
    ROUND(STDDEV(net_irr_percent), 2) AS irr_stddev
FROM private_markets_fund_performance
WHERE net_irr_percent IS NOT NULL
GROUP BY strategy
ORDER BY average_irr DESC;

-- =====================================================
-- 3. MISSING IRR ANALYSIS
-- =====================================================

SELECT
    strategy,
    COUNT(*) AS total_funds,
    COUNT(*) FILTER (WHERE net_irr_percent IS NULL) AS missing_irr_count,
    ROUND(
        COUNT(*) FILTER (WHERE net_irr_percent IS NULL) * 100.0 
        / COUNT(*), 
    2) AS missing_irr_percentage
FROM private_markets_fund_performance
GROUP BY strategy
ORDER BY missing_irr_percentage DESC;

-- =====================================================
-- 4. OUTLIER DETECTION USING Z-SCORE (>2 STD DEV)
-- =====================================================

WITH strategy_stats AS (
    SELECT
        strategy,
        AVG(net_irr_percent) AS avg_irr,
        STDDEV(net_irr_percent) AS stddev_irr
    FROM private_markets_fund_performance
    WHERE net_irr_percent IS NOT NULL
    GROUP BY strategy
)

SELECT
    f.strategy,
    COUNT(*) AS total_funds,
    COUNT(*) FILTER (
        WHERE ABS((f.net_irr_percent - s.avg_irr) / s.stddev_irr) > 2
    ) AS outlier_count,
    ROUND(
        COUNT(*) FILTER (
            WHERE ABS((f.net_irr_percent - s.avg_irr) / s.stddev_irr) > 2
        ) * 100.0 / COUNT(*),
        2
    ) AS outlier_percentage
FROM private_markets_fund_performance f
JOIN strategy_stats s
ON f.strategy = s.strategy
GROUP BY f.strategy
ORDER BY outlier_percentage DESC;