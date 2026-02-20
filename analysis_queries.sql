
-- Total Revenue Over 4 Years
SELECT SUM(revenue) AS total_revenue FROM financial_pnl_data;

-- Yearly Net Profit
SELECT year, net_profit
FROM financial_pnl_data
ORDER BY year;

-- Gross Margin % by Year
SELECT year, gross_margin_percent
FROM financial_pnl_data;

-- Budget vs Actual Revenue Variance
SELECT 
f.year,
f.revenue,
b.budget_revenue,
(f.revenue - b.budget_revenue) AS revenue_variance
FROM financial_pnl_data f
JOIN budget_vs_actual b ON f.year = b.year;
