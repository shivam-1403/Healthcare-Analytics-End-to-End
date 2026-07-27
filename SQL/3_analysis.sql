-- =======================================
-- ANALYSIS
-- =======================================

SELECT * FROM conditions_clean LIMIT 5;

SELECT COUNT(*) FROM conditions_clean;	--38094

-- Top Patients
SELECT patient, COUNT(patient)
FROM conditions_clean
GROUP BY patient
ORDER BY COUNT(patient) DESC;

-- Top Conditions
SELECT code, description, COUNT(code)
FROM conditions_clean
GROUP BY code, description
ORDER BY COUNT(code) DESC;

-- Conditions with no recorded end date
-- Likely ongoing or unresolved conditions
SELECT COUNT(patient)
FROM conditions_clean
WHERE start IS NOT NULL AND stop IS NULL;	-- 8169

-- Duration of recorded conditions
SELECT
	patient,
	encounter,
	code,
	description,
	stop - start AS time
FROM conditions_clean
WHERE stop IS NOT NULL
ORDER BY stop - start DESC
LIMIT 10;

-- Unique Patients
SELECT COUNT(DISTINCT(patient)) FROM conditions_clean;	-- 1147

-- Unique Conditions
SELECT COUNT(DISTINCT(code)) FROM conditions_clean;	-- 202

-- Average condition duration
SELECT AVG(stop - start) as avg_duration
FROM conditions_clean
WHERE stop IS NOT NULL;			-- 584.98

-- Conditions without encounter
SELECT COUNT(*)
FROM conditions_clean
WHERE encounter IS NULL;	--0


SELECT * FROM encounters_clean LIMIT 5;

SELECT COUNT(*) FROM encounters_clean;	-- 61459

-- Avg stay duration
SELECT AVG(stop - start) AS avg_stay
FROM encounters_clean
WHERE stop IS NOT NULL;			-- 06:40:10.657934

-- Unique Patients
SELECT COUNT(DISTINCT patient) FROM encounters_clean;	-- 1163

-- Top Patients wrt longest stay duration
SELECT patient, stop - start AS stay
FROM encounters_clean
WHERE stop IS NOT NULL
ORDER BY stop - start DESC
LIMIT 10;

-- Patients with longest average stay
SELECT patient, AVG(stop - start) AS stay
FROM encounters_clean
WHERE stop IS NOT NULL
GROUP BY patient
ORDER BY AVG(stop - start) DESC;

-- Patientswho visit regulary
SELECT patient, COUNT(patient)
FROM encounters_clean
GROUP BY patient
ORDER BY COUNT(patient) DESC
LIMIT 10;

-- Patients still in hospital or have no end records
SELECT COUNT(patient) FROM encounters_clean WHERE stop IS NULL;	-- 0

-- Total organizations
SELECT COUNT(DISTINCT organization) FROM encounters_clean;	-- 1122

-- Top organizations wrt count of patient visits
SELECT organization, COUNT(patient)
FROM encounters_clean
GROUP BY organization
ORDER BY COUNT(patient) DESC
LIMIT 10;

-- Total providers
SELECT COUNT(DISTINCT provider) FROM encounters_clean;	-- 1123

-- Top organizations wrt count of providers visit
SELECT organization, COUNT(provider)
FROM encounters_clean
GROUP BY organization
ORDER BY COUNT(provider) DESC
LIMIT 10;

-- Total Payers
SELECT COUNT(DISTINCT payer) FROM encounters_clean;

-- Top payers wrt count of patients
SELECT payer, COUNT(DISTINCT patient)
FROM encounters_clean
GROUP BY payer
ORDER BY COUNT(DISTINCT patient) DESC;
-- The same patient is paid by multiple payers

-- Top payers wrt count of organizations
SELECT payer, COUNT(DISTINCT organization)
FROM encounters_clean
GROUP BY payer
ORDER BY COUNT(DISTINCT organization) DESC;
-- The same payer can pay in multiple organizations

-- Top Payer who paid for a person in a specific organizations
SELECT payer, organization, COUNT(DISTINCT patient)
FROM encounters_clean
GROUP BY payer, organization
ORDER BY COUNT(DISTINCT patient) DESC
LIMIT 20;

-- Diversity of encounters with each encounterclass
SELECT encounterclass, COUNT(id)
FROM encounters_clean
GROUP BY encounterclass
ORDER BY COUNT(id) DESC;

-- Diversity of patients with each encounterclass
SELECT encounterclass, COUNT(DISTINCT patient)
FROM encounters_clean
GROUP BY encounterclass
ORDER BY COUNT(DISTINCT patient) DESC;
-- Some patients can have differenct class of encounters

-- Number of unique payers involved in each encounter class
SELECT encounterclass, COUNT(DISTINCT payer)
FROM encounters_clean
GROUP BY encounterclass
ORDER BY COUNT(DISTINCT payer) DESC;
-- All are equal

-- Top encounters
SELECT code, description, COUNT(code)
FROM encounters_clean
GROUP BY code, description
ORDER BY COUNT(code) DESC;

-- Unique encounters
SELECT COUNT(DISTINCT code) FROM encounters_clean;

-- Top Avg Base cost of each encounter
SELECT code, description, AVG(base_encounter_cost) avg_base_cost
FROM encounters_clean
GROUP BY code, description
ORDER BY avg_base_cost DESC;

-- Top Avg Claim cost of each encounter
SELECT code, description, AVG(total_claim_cost) avg_claim_cost
FROM encounters_clean
GROUP BY code, description
ORDER BY avg_claim_cost DESC;

-- Top Patients wrt Avg Base Cost
SELECT patient, AVG(base_encounter_cost) avg_base_cost
FROM encounters_clean
GROUP BY patient
ORDER BY avg_base_cost DESC;

-- Top Patient wrt Avg Claim Cost
SELECT patient, AVG(total_claim_cost) avg_claim_cost
FROM encounters_clean
GROUP BY patient
ORDER BY avg_claim_cost DESC;

-- Top Organizations wrt Avg Base Cost
SELECT organization, AVG(base_encounter_cost) avg_base_cost
FROM encounters_clean
GROUP BY organization
ORDER BY avg_base_cost DESC;

-- Top Organizations wrt Avg Claim Cost
SELECT organization, AVG(total_claim_cost) avg_claim_cost
FROM encounters_clean
GROUP BY organization
ORDER BY avg_claim_cost DESC;

-- Top Payers who paid the most amount
SELECT payer, SUM(payer_coverage)
FROM encounters_clean
GROUP BY payer
ORDER BY SUM(payer_coverage) DESC;


SELECT * FROM patients_clean LIMIT 5;

SELECT COUNT(*) FROM patients_clean;	-- 1163

-- Alive vs Deceased
SELECT 
	SUM(CASE WHEN deathdate IS NULL THEN 1 ELSE 0 END) AS alive,
	SUM(CASE WHEN deathdate IS NOT NULL THEN 1 ELSE 0 END) AS deceased
FROM patients_clean;
-- Alive: 1000	Deceased: 163

-- Min and Max birthdates
SELECT
	MIN(birthdate),
	MAX(birthdate)
FROM patients_clean;

-- Distribution by Gender
SELECT
	SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS males,
	SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS females,
	SUM(CASE WHEN gender NOT IN ('M', 'F') THEN 1 ELSE 0 END) AS others
FROM patients_clean;

-- Distribution by Race
SELECT race, COUNT(id)
FROM patients_clean
GROUP BY race
ORDER BY COUNT(id) DESC;

-- Distribution by Ethnicity
SELECT ethnicity, COUNT(id)
FROM patients_clean
GROUP BY ethnicity
ORDER BY COUNT(id) DESC;

-- Distribution by Marital Status
SELECT
	SUM(CASE WHEN marital = 'M' THEN 1 ELSE 0 END) AS married,
	SUM(CASE WHEN marital = 'S' THEN 1 ELSE 0 END) AS single,
	SUM(CASE WHEN marital IS NULL THEN 1 ELSE 0 END) AS unknown
FROM patients_clean;

-- Distribution by City
SELECT city, COUNT(id)
FROM patients_clean
GROUP BY city
ORDER BY COUNT(id) DESC;
-- Most are from Boston (116)

-- Distribution by County
SELECT county, COUNT(id)
FROM patients_clean
GROUP BY county
ORDER BY COUNT(id) DESC;

-- Who had the highest healthcare expenses
SELECT id, first, last, healthcare_expenses
FROM patients_clean
WHERE healthcare_expenses = (
	SELECT MAX(healthcare_expenses) FROM patients_clean);

-- Who had the lowest healthcare expenses
SELECT id, first, last, healthcare_expenses
FROM patients_clean
WHERE healthcare_expenses = (
	SELECT MIN(healthcare_expenses) FROM patients_clean);

-- Who had the highest healthcare coverage
SELECT id, first, last, healthcare_coverage
FROM patients_clean
WHERE healthcare_coverage = (
	SELECT MAX(healthcare_coverage) FROM patients_clean);

-- Who had the lowest healthcare coverage
SELECT id, first, last, healthcare_coverage
FROM patients_clean
WHERE healthcare_coverage = (
	SELECT MIN(healthcare_coverage) FROM patients_clean);
-- These are more than one, total 95


-- Which diseases generate highest healthcare costs?
SELECT 
	c.code,
	c.description,
	AVG(e.total_claim_cost) AS avg_claim_cost
FROM
conditions_clean c
LEFT JOIN encounters_clean e
ON c.encounter = e.id
GROUP BY c.code, c.description
ORDER BY avg_base_cost DESC
LIMIT 5;

-- Top diseases with gender distribution
SELECT
	c.code,
	c.description,
	SUM(CASE WHEN p.gender = 'M' THEN 1 ELSE 0 END) AS male,
	SUM(CASE WHEN p.gender = 'F' THEN 1 ELSE 0 END) AS female
FROM conditions_clean c
LEFT JOIN patients_clean p
ON c.patient = p.id
GROUP BY c.code, c.description
ORDER BY 
	SUM(CASE WHEN p.gender = 'M' THEN 1 ELSE 0 END) + SUM(CASE WHEN p.gender = 'F' THEN 1 ELSE 0 END)
DESC
LIMIT 5;

-- emergency utilization by age group
SELECT
	CASE
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) < 18 THEN '0-17'
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) BETWEEN 18 AND 35 THEN '18-35'
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) BETWEEN 36 AND 60 THEN '36-60'
		ELSE '60+'
	END AS age_group,
	COUNT(*) AS emergency_visits
FROM encounters_clean e
LEFT JOIN patients_clean p
ON e.patient = p.id
WHERE e.encounterclass = 'EMERGENCY'
GROUP BY age_group
ORDER BY emergency_visits;

-- Which conditions cause the most emergency visits across different age groups, and what is their average claim cost?
SELECT
	CASE
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) < 18 THEN '0-17'
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) BETWEEN 18 AND 35 THEN '18-35'
		WHEN EXTRACT(YEAR FROM age(e.start, p.birthdate)) BETWEEN 36 AND 60 THEN '36-60'
		ELSE '60+'
	END AS age_group,
	c.description,
	COUNT(*) AS emergency_visits,
	AVG(e.total_claim_cost) AS avg_claim_cost
FROM encounters_clean e
LEFT JOIN conditions_clean c
ON e.id = c.encounter
LEFT JOIN patients_clean p
ON e.patient = p.id
WHERE e.encounterclass = 'EMERGENCY'
GROUP BY age_group, c.description
ORDER BY age_group, emergency_visits DESC, avg_claim_cost DESC;