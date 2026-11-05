CREATE DATABASE central_texas_birds;

#CHECKING IMPORTS FOR COUNT TO RETURN 14303
SELECT 
	COUNT(*)
FROM birds_clean;

#CHECKING COLUMN TYPES
DESCRIBE birds_clean;

SELECT
	eventDate
FROM birds_clean
LIMIT 10;

SELECT
	COUNT(*)
FROM birds_clean
WHERE eventDate LIKE '%Z';

SELECT
    COUNT(*)
FROM birds_clean
WHERE eventDate LIKE '%.%' AND
eventDate LIKE '%Z';

#ONVER TO DATETIME
SELECT
	eventDate,
	STR_TO_DATE(LEFT(eventDate, 10), '%Y-%m-%d') AS observation_date
FROM birds_clean
LIMIT 5; 

#CHECKING IF CONVERSION WORKED ON ALL
SELECT 
	COUNT(*)
FROM birds_clean
WHERE STR_TO_DATE(LEFT(eventDate, 10), '%Y-%m-%d') IS NULL;

#ADD COLUMN
ALTER TABLE birds_clean
ADD COLUMN observation_date DATE; 

#CHECK IF COLUMN HAS CORRECT TYPE
DESCRIBE birds_clean;

#POPULATING COLUMN
UPDATE birds_clean
SET observation_date =STR_TO_DATE(
    LEFT(eventDate, 10),
    '%Y-%m-%d'
);
