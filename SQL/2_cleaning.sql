-- ==============================
-- CLEANING
-- ==============================


-- ==================
-- patients_raw
-- ==================

CREATE TABLE patients_clean AS
SELECT
	TRIM(id) AS id,
	CAST(NULLIF(TRIM(birthdate), '') AS DATE) AS birthdate,
	CAST(NULLIF(TRIM(deathdate), '') AS DATE) AS deathdate,
	TRIM(first) AS first,
	TRIM(last) AS last,
	UPPER(TRIM(gender)) AS gender,
	UPPER(TRIM(race)) AS race,
	UPPER(TRIM(ethnicity)) AS ethnicity,
	UPPER(TRIM(marital)) AS marital,
	TRIM(birthplace) AS birthplace,
	TRIM(address) AS address,
	UPPER(TRIM(city)) AS city,
	UPPER(TRIM(county)) AS county,
	TRIM(zip) AS zip,
	CAST(NULLIF(TRIM(lat), '') AS DECIMAL(10, 6)) AS lat,
	CAST(NULLIF(TRIM(lon), '') AS DECIMAL(10, 6)) AS lon,
	CAST(NULLIF(TRIM(healthcare_expenses), '') AS DECIMAL(12, 2)) AS healthcare_expenses,
	CAST(NULLIF(TRIM(healthcare_coverage), '') AS DECIMAL(12, 2)) AS healthcare_coverage
FROM patients_raw;

SELECT COUNT(*) FROM patients_clean;
SELECT * FROM patients_clean LIMIT 5;


-- ==================
-- encounters_raw
-- ==================
CREATE TABLE encounters_clean AS
SELECT
	TRIM(id) AS id,
	CAST(NULLIF(TRIM(start), '') AS TIMESTAMP) AS start,
	CAST(NULLIF(TRIM(stop), '') AS TIMESTAMP) AS stop,
	TRIM(patient) AS patient,
	TRIM(organization) AS organization,
	TRIM(provider) AS provider,
	TRIM(payer) AS payer,
	UPPER(TRIM(encounterclass)) AS encounterclass,
	TRIM(code) AS code,
	TRIM(description) AS description,
	CAST(NULLIF(TRIM(base_encounter_cost), '') AS DECIMAL(12, 2)) AS base_encounter_cost,
	CAST(NULLIF(TRIM(total_claim_cost), '') AS DECIMAL(12, 2)) AS total_claim_cost,
	CAST(NULLIF(TRIM(payer_coverage), '') AS DECIMAL(12, 2)) AS payer_coverage,
	TRIM(reasoncode) AS reasoncode,
	TRIM(reasondescription) AS reasondescription
FROM encounters_raw;

SELECT COUNT(*) FROM encounters_clean;
SELECT * FROM encounters_clean LIMIT 5;
SELECT DISTINCT(encounterclass) FROM encounters_clean;


-- ==================
-- conditions_raw
-- ==================
CREATE TABLE conditions_clean AS
SELECT
	CAST(NULLIF(TRIM(start), '') AS DATE) AS start,
	CAST(NULLIF(TRIM(stop), '') AS DATE) AS stop,
	TRIM(patient) AS patient,
	TRIM(encounter) AS encounter,
	TRIM(code) AS code,
	TRIM(description) AS description
FROM conditions_raw;

SELECT COUNT(*) FROM conditions_clean;
SELECT * FROM conditions_clean LIMIT 5;
--duplicacy check:
SELECT patient, code, start, COUNT(*)
FROM conditions_clean
GROUP BY patient, code, start
HAVING COUNT(*) > 1;