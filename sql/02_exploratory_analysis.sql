# TOP 10 OBSVERVED BIRD SPECIES IN AREA
SELECT
	species,
	COUNT(*) AS total_observations
FROM birds_clean
GROUP BY species
ORDER BY total_observations DESC
LIMIT 10;

#PERCENTAGE OF TOTAL

WITH top_10 AS(
SELECT
	species,
	COUNT(*) AS total_observations
FROM birds_clean
GROUP BY species
ORDER BY total_observations DESC
LIMIT 10)

SELECT
	species,
    total_observations,
    ROUND(((total_observations/(SELECT COUNT(*)FROM birds_clean)) * 100),1) AS percent
FROM top_10
ORDER BY total_observations DESC;

#MONTHS AND BIRD OBSVERATIONS

SELECT 
	MONTH(observation_date) AS month,
    COUNT(*) AS total_observations
FROM birds_clean
GROUP BY MONTH(observation_date)
ORDER BY month; 

#APRIL HAS MOST OBSERVATIONS. WHICH SPECIES WERE OBSVERED THE MOST

SELECT
	species,
	COUNT(*) AS total_observed_in_april
FROM birds_clean
WHERE MONTH(observation_date) = 4
GROUP BY species
ORDER BY total_observed_in_april DESC
LIMIT 5;

#AUGUST HAS THE LEAST. WHICH SPECIES OBSERVED THE MOST

SELECT
	species,
	COUNT(*) AS total_observed_in_august
FROM birds_clean
WHERE MONTH(observation_date) = 8
GROUP BY species
ORDER BY total_observed_in_august DESC
LIMIT 5;

#GREAT-TAILED GRACKLE TRACKING
SELECT
	MONTH(observation_date) AS month,
	COUNT(*) AS Quiscalus_mexicanus_count
FROM birds_clean
WHERE species = "Quiscalus mexicanus"
GROUP BY MONTH(observation_date)
ORDER BY month;

#PERCENTAGE PER MONTH

WITH total_count AS(SELECT
	MONTH(observation_date) AS month,
	COUNT(*) AS Quiscalus_mexicanus_count
FROM birds_clean
WHERE species = "Quiscalus mexicanus"
GROUP BY MONTH(observation_date)
)

SELECT
	month,
	 Quiscalus_mexicanus_count,
    ROUND(((Quiscalus_mexicanus_count/(SELECT COUNT(*) FROM birds_clean WHERE species = "Quiscalus mexicanus" )) * 100),1) AS percentage
FROM total_count
ORDER BY month;

#How many Great-tailed Grackle and Northern Cardinal observations were recorded in each month

SELECT
	MONTH(observation_date) AS month,
    species,
    COUNT(*)
FROM birds_clean
WHERE species = 'Quiscalus mexicanus' OR species = 'Cardinalis cardinalis'
GROUP BY species, month
ORDER BY month;

#Monthly species rank

WITH monthly_species_counts AS ( 

SELECT
	MONTH(observation_date) AS month,
    species,
    COUNT(*) AS total_observations
FROM birds_clean
GROUP BY species, month
 ),

ranked_species AS (SELECT 
*,
RANK () OVER(
	PARTITION BY month
    ORDER BY total_observations DESC) AS rk
FROM monthly_species_counts)

SELECT 
*
FROM ranked_species
WHERE rk <= 3
ORDER BY month, rk, species;
#############################################
WITH monthly_species_counts AS ( 

SELECT
	MONTH(observation_date) AS month,
    species,
    COUNT(*) AS total_observations
FROM birds_clean
GROUP BY species, month
 ),

ranked_species AS (SELECT 
*,
RANK () OVER(
	PARTITION BY month
    ORDER BY total_observations DESC) AS rk
FROM monthly_species_counts)

SELECT 
species,
COUNT(*) AS rank_1
FROM ranked_species
WHERE rk = 1
GROUP BY species
ORDER BY rank_1 DESC;

#Checking for ties
WITH monthly_species_counts AS ( 

SELECT
	MONTH(observation_date) AS month,
    species,
    COUNT(*) AS total_observations
FROM birds_clean
GROUP BY species, month
 ),

ranked_species AS (SELECT 
*,
RANK () OVER(
	PARTITION BY month
    ORDER BY total_observations DESC) AS rk
FROM monthly_species_counts)

SELECT 
	month,
	COUNT(*) AS first_place_species_count
FROM ranked_species
WHERE rk = 1
GROUP BY month;

#Top 10 bird families ranked by distinct species 

SELECT
	COUNT(DISTINCT species) AS species_count, 
	family
FROM birds_clean
GROUP BY family
ORDER BY species_count DESC
LIMIT 10;

#Top 10 bird families ranked by distinct species with observation count
SELECT
	COUNT(DISTINCT species) AS species_count, 
	COUNT(*) AS total_observations,
	family
FROM birds_clean
GROUP BY family
ORDER BY species_count DESC
LIMIT 10;

# Average observations per species

WITH top_10_families AS(
SELECT
	COUNT(DISTINCT species) AS species_count, 
	COUNT(*) AS total_observations,
	family
FROM birds_clean
GROUP BY family
ORDER BY species_count DESC
LIMIT 10
)

SELECT 
*,
ROUND((total_observations / species_count),2) AS average_per_species 
FROM top_10_families;

#Top 5 familes by observations

SELECT 
	family,
	COUNT(*) AS total_observations
FROM birds_clean
GROUP BY family
ORDER BY total_observations DESC
LIMIT 5;

#Top 5 species obsverved in the family Anatidae

SELECT 
	species,
    COUNT(*) AS total_observations
FROM birds_clean
WHERE family = 'Anatidae'
GROUP BY species
ORDER BY total_observations DESC
LIMIT 5;