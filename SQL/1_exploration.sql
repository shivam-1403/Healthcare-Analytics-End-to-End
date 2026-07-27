-- ==============================================================
-- EXPLORATION
-- ==============================================================


-- ======================================
-- patients_raw
-- ======================================

-- Total Rows
SELECT COUNT(*) FROM patients_raw;		--1163

-- Sample
SELECT * FROM patients_raw LIMIT 5;

-- Total values per column
SELECT
	COUNT(id) AS c_id,										--1163
	COUNT(birthdate) AS c_birthdate,						--1163
	COUNT(deathdate) AS c_deathdate,						--163
	COUNT(ssn) AS c_ssn,									--1163
	COUNT(drivers) AS c_drivers,							--948
	COUNT(passport) AS c_passport,							--887
	COUNT(prefix) AS c_prefix,								--918
	COUNT(first) AS c_first,								--1163
	COUNT(last) AS c_last,									--1163
	COUNT(suffix) AS c_suffix,								--16
	COUNT(maiden) AS c_maiden,								--331
	COUNT(marital) AS c_marital,							--779
	COUNT(race) AS c_race,									--1163
	COUNT(ethnicity) AS c_ethnicity,						--1163
	COUNT(gender) AS c_gender,								--1163
	COUNT(birthplace) AS c_birthplace,						--1163
	COUNT(address) AS c_address,							--1163
	COUNT(city) AS c_city,									--1163
	COUNT(state) AS c_state,								--1163
	COUNT(county) AS c_country,								--1163
	COUNT(zip) AS c_zip,									--618
	COUNT(lat) AS c_lat,									--1163
	COUNT(lon) AS c_lon,									--1163
	COUNT(healthcare_expenses) AS c_healthcare_expenses,	--1163
	COUNT(healthcare_coverage) AS c_healthcare_coverage		--1163
FROM patients_raw;

-- Total distinct values per column
SELECT
	COUNT(DISTINCT(id)) AS cd_id,										--1163
	COUNT(DISTINCT(birthdate)) AS cd_birthdate,							--987
	COUNT(DISTINCT(deathdate)) AS cd_deathdate,							--163
	COUNT(DISTINCT(ssn)) AS cd_ssn,										--1163
	COUNT(DISTINCT(drivers)) AS cd_drivers,								--941
	COUNT(DISTINCT(passport)) AS cd_passport,							--887
	COUNT(DISTINCT(prefix)) AS cd_prefix,								--3
	COUNT(DISTINCT(first)) AS cd_first,									--1002
	COUNT(DISTINCT(last)) AS cd_last,									--477
	COUNT(DISTINCT(suffix)) AS cd_suffix,								--3
	COUNT(DISTINCT(maiden)) AS cd_maiden,								--248
	COUNT(DISTINCT(marital)) AS cd_marital,								--2
	COUNT(DISTINCT(race)) AS cd_race,									--6
	COUNT(DISTINCT(ethnicity)) AS cd_ethnicity,							--2
	COUNT(DISTINCT(gender)) AS cd_gender,								--2
	COUNT(DISTINCT(birthplace)) AS cd_birthplace,						--317
	COUNT(DISTINCT(address)) AS cd_address,								--1163
	COUNT(DISTINCT(city)) AS cd_city,									--256
	COUNT(DISTINCT(state)) AS cd_state,									--1
	COUNT(DISTINCT(county)) AS cd_country,								--13
	COUNT(DISTINCT(zip)) AS cd_zip,										--223
	COUNT(DISTINCT(lat)) AS cd_lat,										--1163
	COUNT(DISTINCT(lon)) AS cd_lon,										--1163
	COUNT(DISTINCT(healthcare_expenses)) AS cd_healthcare_expenses,		--1163
	COUNT(DISTINCT(healthcare_coverage)) AS cd_healthcare_coverage		--1036
FROM patients_raw;

-- Null values per column (id, ssn, address, lat, lon, healthcare_expenses are not included because they have 1163 distinct values which are the total values of rows as well, so they are complete)
SELECT				
	COUNT(CASE WHEN birthdate IS NULL OR TRIM(birthdate) = '' THEN 1 END) AS n_birthdate,								--0
	COUNT(CASE WHEN deathdate IS NULL OR TRIM(deathdate) = '' THEN 1 END) AS n_deathdate,								--1000
	COUNT(CASE WHEN drivers IS NULL OR TRIM(drivers) = '' THEN 1 END) AS n_drivers,										--215
	COUNT(CASE WHEN passport IS NULL OR TRIM(passport) = '' THEN 1 END) AS n_passport,									--276
	COUNT(CASE WHEN prefix IS NULL OR TRIM(prefix) = '' THEN 1 END) AS n_prefix,										--245
	COUNT(CASE WHEN first IS NULL OR TRIM(first) = '' THEN 1 END) AS n_first,											--0
	COUNT(CASE WHEN last IS NULL OR TRIM(last) = '' THEN 1 END) AS n_last,												--0
	COUNT(CASE WHEN suffix IS NULL OR TRIM(suffix) = '' THEN 1 END) AS n_suffix,										--1147
	COUNT(CASE WHEN maiden IS NULL OR TRIM(maiden) = '' THEN 1 END) AS n_maiden,										--832
	COUNT(CASE WHEN marital IS NULL OR TRIM(marital) = '' THEN 1 END) AS n_marital,										--384
	COUNT(CASE WHEN race IS NULL OR TRIM(race) = '' THEN 1 END) AS n_race,												--0
	COUNT(CASE WHEN ethnicity IS NULL OR TRIM(ethnicity) = '' THEN 1 END) AS n_ethnicity,								--0
	COUNT(CASE WHEN gender IS NULL OR TRIM(gender) = '' THEN 1 END) AS n_gender,										--0
	COUNT(CASE WHEN birthplace IS NULL OR TRIM(birthplace) = '' THEN 1 END) AS n_birthplace,							--0
	COUNT(CASE WHEN city IS NULL OR TRIM(city) = '' THEN 1 END) AS n_city,												--0
	COUNT(CASE WHEN state IS NULL OR TRIM(state) = '' THEN 1 END) AS n_state,											--0
	COUNT(CASE WHEN county IS NULL OR TRIM(county) = '' THEN 1 END) AS n_county,										--0
	COUNT(CASE WHEN zip IS NULL OR TRIM(zip) = '' THEN 1 END) AS n_zip,													--545
	COUNT(CASE WHEN healthcare_coverage IS NULL OR TRIM(healthcare_coverage) = '' THEN 1 END) AS n_healthcare_coverage	--0
FROM patients_raw;

-- Distinct values
SELECT DISTINCT(prefix) FROM patients_raw;
SELECT DISTINCT(suffix) FROM patients_raw;
SELECT DISTINCT(marital) FROM patients_raw;
SELECT DISTINCT(race) FROM patients_raw;
SELECT DISTINCT(ethnicity) FROM patients_raw;
SELECT DISTINCT(gender) FROM patients_raw;
SELECT DISTINCT(state) FROM patients_raw;

-- Duplicate id check
SELECT id, COUNT(*)
FROM patients_raw
GROUP BY id
HAVING COUNT(*) > 1;

-- Distribution Check
SELECT gender, COUNT(*)
FROM patients_raw
GROUP BY gender;

SELECT race, COUNT(*)
FROM patients_raw
GROUP BY race;

SELECT ethnicity, COUNT(*)
FROM patients_raw
GROUP BY ethnicity;

SELECT marital, COUNT(*)
FROM patients_raw
GROUP BY marital;


-- ======================================
-- encounters_raw
-- ======================================

-- Total Rows
SELECT COUNT(*) FROM encounters_raw;		--61459

-- Sample
SELECT * FROM encounters_raw LIMIT 5;

-- Total values per column
SELECT
	COUNT(id) AS c_id,										--61459
	COUNT(start) AS c_start,								--61459
	COUNT(stop) AS c_stop,									--61459
	COUNT(patient) AS c_patient,							--61459
	COUNT(organization) AS c_organization,					--61459
	COUNT(provider) AS c_provider,							--61459
	COUNT(payer) AS c_payer,								--61459
	COUNT(encounterclass) AS c_encounterclass,				--61459
	COUNT(code) AS c_code,									--61459
	COUNT(description) AS c_description,					--61459
	COUNT(base_encounter_cost) AS c_base_encounter_cost,	--61459
	COUNT(total_claim_cost) AS c_total_claim_cost,			--61459
	COUNT(payer_coverage) AS c_payer_coverage,				--61459
	COUNT(reasoncode) AS c_reasoncode,						--15957
	COUNT(reasondescription) AS c_reasondescription			--15957
FROM encounters_raw;

-- Total distinct values per column
SELECT
	COUNT(DISTINCT(id)) AS cd_id,									--61459
	COUNT(DISTINCT(start)) AS cd_start,								--58419
	COUNT(DISTINCT(stop)) AS cd_stop,								--58805
	COUNT(DISTINCT(patient)) AS cd_patient,							--1163
	COUNT(DISTINCT(organization)) AS cd_organization,				--1122
	COUNT(DISTINCT(provider)) AS cd_provider,						--1123
	COUNT(DISTINCT(payer)) AS cd_payer,								--10
	COUNT(DISTINCT(encounterclass)) AS cd_encounterclass,			--6
	COUNT(DISTINCT(code)) AS cd_code,								--50
	COUNT(DISTINCT(description)) AS cd_description,					--59
	COUNT(DISTINCT(base_encounter_cost)) AS cd_base_encounter_cost,	--2
	COUNT(DISTINCT(total_claim_cost)) AS cd_total_claim_cost,		--25582
	COUNT(DISTINCT(payer_coverage)) AS cd_payer_coverage,			--7580
	COUNT(DISTINCT(reasoncode)) AS cd_reasoncode,					--104
	COUNT(DISTINCT(reasondescription)) AS cd_reasondescription		--104
FROM encounters_raw;

-- null values per column
SELECT
	SUM(CASE WHEN id IS NULL OR TRIM(id) = '' THEN 1 ELSE 0 END) AS n_id,														--0
	SUM(CASE WHEN start IS NULL OR TRIM(start) = '' THEN 1 ELSE 0 END) AS n_start,												--0
	SUM(CASE WHEN stop IS NULL OR TRIM(stop) = '' THEN 1 ELSE 0 END) AS n_stop,													--0
	SUM(CASE WHEN patient IS NULL OR TRIM(patient) = '' THEN 1 ELSE 0 END) AS n_patient,										--0
	SUM(CASE WHEN organization IS NULL OR TRIM(organization) = '' THEN 1 ELSE 0 END) AS n_organization,							--0
	SUM(CASE WHEN provider IS NULL OR TRIM(provider) = '' THEN 1 ELSE 0 END) AS n_provider,										--0
	SUM(CASE WHEN payer IS NULL OR TRIM(payer) = '' THEN 1 ELSE 0 END) AS n_payer,												--0
	SUM(CASE WHEN encounterclass IS NULL OR TRIM(encounterclass) = '' THEN 1 ELSE 0 END) AS n_encounterclass,					--0
	SUM(CASE WHEN code IS NULL OR TRIM(code) = '' THEN 1 ELSE 0 END) AS n_code,													--0
	SUM(CASE WHEN description IS NULL OR TRIM(description) = '' THEN 1 ELSE 0 END) AS n_description,							--0
	SUM(CASE WHEN base_encounter_cost IS NULL OR TRIM(base_encounter_cost) = '' THEN 1 ELSE 0 END) AS n_base_encounter_cost,	--0
	SUM(CASE WHEN total_claim_cost IS NULL OR TRIM(total_claim_cost) = '' THEN 1 ELSE 0 END) AS n_total_claim_cost,				--0
	SUM(CASE WHEN payer_coverage IS NULL OR TRIM(payer_coverage) = '' THEN 1 ELSE 0 END) AS n_payer_coverage,					--0
	SUM(CASE WHEN reasoncode IS NULL OR TRIM(reasoncode) = '' THEN 1 ELSE 0 END) AS n_reasoncode,								--45502
	SUM(CASE WHEN reasondescription IS NULL OR TRIM(reasondescription) = '' THEN 1 ELSE 0 END) AS n_reasondescription			--45502
FROM encounters_raw;

-- Distinct values
SELECT DISTINCT(payer) FROM encounters_raw;
SELECT DISTINCT(encounterclass) FROM encounters_raw;
SELECT DISTINCT(base_encounter_cost) FROM encounters_raw;

-- Duplicate id check
SELECT id, COUNT(*)
FROM encounters_raw
GROUP BY id
HAVING COUNT(*) > 1;

-- Distribution Check
SELECT encounterclass, COUNT(*)
FROM encounters_raw
GROUP BY encounterclass;


-- ======================================
-- conditions_raw
-- ======================================

-- Total Rows
SELECT COUNT(*) FROM conditions_raw;	--38094

-- Sample
SELECT * FROM conditions_raw LIMIT 5;

-- Total values per column
SELECT
	COUNT(start) AS c_start,			--38094
	COUNT(stop) AS c_stop,				--29925
	COUNT(patient) AS c_patient,		--38094
	COUNT(encounter) AS c_encounter,	--38094
	COUNT(code) AS c_code,				--38094
	COUNT(description) AS c_description	--38094
FROM conditions_raw;

-- Total Distinct values per column
SELECT
	COUNT(DISTINCT(start)) AS cd_start,				--12995
	COUNT(DISTINCT(stop)) AS cd_stop,				--11508
	COUNT(DISTINCT(patient)) AS cd_patient,			--1147
	COUNT(DISTINCT(encounter)) AS cd_encounter,		--26904
	COUNT(DISTINCT(code)) AS cd_code,				--202
	COUNT(DISTINCT(description)) AS cd_description	--204
FROM conditions_raw;

-- Null values per column
SELECT
	SUM(CASE WHEN start IS NULL OR TRIM(start) = '' THEN 1 ELSE 0 END) AS n_start,					--0
	SUM(CASE WHEN stop IS NULL OR TRIM(stop) = '' THEN 1 ELSE 0 END) AS n_stop,						--8169
	SUM(CASE WHEN patient IS NULL OR TRIM(patient) = '' THEN 1 ELSE 0 END) AS n_patient,			--0
	SUM(CASE WHEN encounter IS NULL OR TRIM(encounter) = '' THEN 1 ELSE 0 END) AS n_encounter,		--0
	SUM(CASE WHEN code IS NULL OR TRIM(code) = '' THEN 1 ELSE 0 END) AS n_code,						--0
	SUM(CASE WHEN description IS NULL OR TRIM(description) = '' THEN 1 ELSE 0 END) AS n_description	--0
FROM conditions_raw;

-- Duplicate Check
SELECT patient, code, start, COUNT(*)
FROM conditions_raw
GROUP BY patient, code, start
HAVING COUNT(*) > 1;