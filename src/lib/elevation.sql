WITH region AS (
 SELECT (substr(mesh_code,3,2)::int-38)*80+mesh_code[6]::int*10+mesh_code[8]::int AS x,
 (mesh_code[:2]::int-53)*80+mesh_code[5]::int*10+mesh_code[7]::int AS y, mean_elevation_m
 FROM nlftp.terrain.elevation_slope_by_mesh_1km
 WHERE left(mesh_code,4) IN ('5238','5239','5338','5339')

)
SELECT y, list(round(mean_elevation_m)::int ORDER BY x) AS heights FROM region
WHERE x BETWEEN 31 AND 85 AND y BETWEEN -13 AND 19 GROUP BY y ORDER BY y DESC
