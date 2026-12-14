# sql_final_project
Compare natural vs mining-induced quakes in Utah.</p><p>
Hypothesis - Natural quakes more common and more severe on average than mining-induced quakes. Also deeper than mining-induced quakes as well as predict greater range for depth and magnitude.
--
12/7/2026</p><p>
Use Utah Geological Survey data found at the Utah Geospatial Resource Center to compare the relative magnitudes and depths of mining-induced and natural earthquakes in Utah.</p><p>
If location data available, compare soil types and faults with earthquake severities</p><p>
(12/8/2026 note: soil type and fault type tables do not have geospatial location data to link to earthquake tables)
--
12/8/2026</p><p>
Use Google Collab to combine tables into database. Video of process on class syllabus.
--
12/10/2026</p><p>
Goal is to first find what percentage of the state's quakes are mining-induced, then to find average depth and severity of each. This will require a left join and elimination of null values to eliminate mining-induced quakes from the overall earthquake data to filter for natural quakes.</p><p>
Next step to find range of values for depth and magnitudes for both mining-induced and natural quakes.</p><p>
Issue for timing - One record of a mining-induced quake in 1926, and then a large gap until 1974. Opted to not use any quakes until 1974 for reliable data.
--
12/12/2026</p><p>
Query taking 20 minutes when using CTEs to create common column for joins - created index for both tables to reduce query times. Still need to match values in joins - cannot match on index alone.
--
12/13/2026</p><p>
Much faster queries with indexes.</p><p>
Found negative values when calculating ranges for magnitudes. Negative magnitudes do exist, but negative 9.99 is outlier - eliminated from all calculations using WHERE.
--
Hypothesis proven for natural quakes being more common and deeper on average than mining-induced quakes. Also proven to have greater range for depth and magnitude.</p><p>
Hypothesis disproven for natural quakes being more severe on average than mining-induced quakes. Mining-induced quakes are more severe on average than natural quakes.
--
