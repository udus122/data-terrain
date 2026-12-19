WITH data AS (SELECT mesh_code[6]::int*10+mesh_code[8]::int AS x, mesh_code[5]::int*10+mesh_code[7]::int AS y,
round(value / (6371.0088^2*radians(1./80)*(sin(radians((4241+y)/120.))-sin(radians((4240+y)/120.)))))::int AS v
FROM e_stat.census.population_by_mesh_1km
WHERE mesh_80km_code='5339' AND item_code='0010')
SELECT j, list(v ORDER BY i) AS vals FROM range(47,74) a(i) CROSS JOIN range(34,51) b(j) LEFT JOIN data ON i=x AND j=y GROUP BY j ORDER BY j DESC
