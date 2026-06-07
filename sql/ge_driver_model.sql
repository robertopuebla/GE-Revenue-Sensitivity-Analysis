CREATE TABLE ge_driver_model AS
SELECT
    g.year,
    g.revenue,
    g.net_income,
    m.industrial_production,
    m.gdp_growth,
    m.interest_rate,
    m.air_traffic
FROM ge_income g
JOIN macro_data m
ON g.year = m.year;