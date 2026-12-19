WITH data AS (SELECT floor((longitude-139)*80)::int AS x, floor(latitude*120)::int-4240 AS y, round(avg(current_price))::int AS v
FROM reinfolib.real_estate.land_prices
WHERE year=2026 AND land_price_type=0 AND longitude BETWEEN 139 AND 140 AND latitude BETWEEN 35 AND 36 AND current_price>0 GROUP BY 1,2)
SELECT j, list(v ORDER BY i) AS vals FROM range(47,74) a(i) CROSS JOIN range(34,51) b(j) LEFT JOIN data ON i=x AND j=y GROUP BY j ORDER BY j DESC
