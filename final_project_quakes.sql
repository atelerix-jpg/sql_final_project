-- First, examine what percentage of Utah's earthquakes since mining quakes started being tracked have been caused by mining --
-- Create a column with equivalent values in order to join - concatinate magnitude, year, month, day - too slow, replaced with index --

CREATE INDEX idx_ee_time
	ON Earthquake_Epicenters (Year, Mo, Day, Hr, Min_);

CREATE INDEX idx_emi_time
	ON Earthquakes_Mining_Induced (Year, Mo, Day, Hr, Min_);

SELECT *
FROM Earthquake_Epicenters ee 
	LEFT JOIN Earthquakes_Mining_Induced emi 
		ON ee.Year = emi.Year
		AND ee.Mo = emi.Mo 
		AND ee.Day = emi.Day
		AND ee.Hr = emi.Hr 
		AND ee.Min_ = emi.Min_
WHERE emi.year IS NOT NULL
ORDER BY ee.Year, ee.Mo, ee.Day
LIMIT 5;

-- First recorded mining-related quake in 1928 then gap until 1974, assume tracking started in 1974 --
-- Now find percentage of mining-related quakes tracked since 1974 --

WITH mining AS (
	SELECT CASE WHEN EXISTS (
		SELECT 1
		FROM Earthquakes_Mining_Induced emi
		WHERE emi.Year = ee.Year
			AND emi.Mo   = ee.Mo
			AND emi.Day  = ee.Day
			AND emi.Hr   = ee.Hr
			AND emi.Min_ = ee.Min_
			AND ROUND(emi.Mag, 1) = ROUND(ee.Mag, 1)
		) THEN 1 ELSE 0 END AS is_mining
	FROM Earthquake_Epicenters ee
	WHERE ee.Year >= 1974
)
SELECT ROUND(100 * AVG(is_mining), 2)       AS pct_mining_induced,
	   ROUND(100 - 100 * AVG(is_mining), 2) AS pct_natural
FROM mining;

-- Mining-induced quakes only account for 0.03% of Utah's earthquakes --
-- How do the magnitudes and depths of the mining-induced quakes differ from Utah's natural quakes? --

SELECT  ROUND(AVG(depth), 2) AS avg_depth_mining,
		ROUND(AVG(Mag), 2) AS avg_magnitude_mining
FROM Earthquakes_Mining_Induced emi
WHERE Year > 1928
	AND Mag != -9.99;

-- Average depth 3.97km and average magnitude 1.49 when induced by mining --
-- Need to remove all mining-induced quakes in order to calculate natural quakes --

SELECT ROUND(AVG(ee.depth), 2) AS avg_depth_natural,
	   ROUND(AVG(ee.Mag), 2) AS avg_magnitude_natural
FROM Earthquake_Epicenters ee 
	LEFT JOIN Earthquakes_Mining_Induced emi 
		ON ee.Year = emi.Year
		AND ee.Mo = emi.Mo 
		AND ee.Day = emi.Day
		AND ee.Hr = emi.Hr 
		AND ee.Min_ = emi.Min_
WHERE emi.Year IS NULL
	AND ee.Mag != -9.99
	AND ee.Year >= 1974;

-- Average depth 6.02km and average magnitude 1.41 when not induced by mining --
-- What is the full range of depth and magnitude of natural quakes vs mining-induced quakes? --

SELECT  MAX(depth) - MIN(depth) AS depth_range,
		MAX(Mag) - MIN(Mag) AS mag_range
FROM Earthquakes_Mining_Induced emi 
WHERE Year > 1928
	AND Mag != -9.99;

-- Mining-induced quakes have a rather large range, 33.5km. --
-- Errors in data - Minimum Magnitude recorded as -10. Removed -10 from this and all preceding queries --
-- Magnitude range found to be 5.0 for mining-induced quakes --

SELECT  MAX(ee.depth) - MIN(ee.depth) AS depth_range,
		MAX(ee.Mag) - MIN(ee.Mag) AS mag_range
FROM Earthquake_Epicenters ee 
	LEFT JOIN Earthquakes_Mining_Induced emi 
		ON ee.Year = emi.Year
		AND ee.Mo = emi.Mo 
		AND ee.Day = emi.Day
		AND ee.Hr = emi.Hr 
		AND ee.Min_ = emi.Min_
WHERE emi.Year IS NULL
	AND ee.Mag != -9.99
	AND ee.Year >= 1974;

-- The depth range for natural quakes is far greater at 92.5km with a magnitude range of 7.09 --

-- Conclusion - mining produces very, very few earthquakes. The earthquakes it does produce are, on average, more shallow and slightly higher in magnitude --
-- However, while on average less severe in magnitude, natural quakes have a far greater range for magnitude, potentially being far more severe, especially --
-- as they are far more common --