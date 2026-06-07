SELECT
    g.year,
    g.revenue,
    m.industrial_production,
    m.gdp_growth
FROM ge_income g
JOIN macro_data m
ON g.year = m.year;