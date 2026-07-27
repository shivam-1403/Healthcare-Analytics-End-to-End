# Healthcare Data Analysis – Key Insights

## Dataset Overview

The project analyzes synthetic healthcare records containing patient demographics, medical conditions, hospital encounters, insurance payer information, and healthcare costs. The analysis was performed using PostgreSQL through structured data exploration, cleaning, aggregation, and multi-table joins.

---

# Data Exploration & Cleaning Insights

* The dataset contains:

  * 1,163 patients
  * 38,094 condition records
  * 61,459 encounter records

* Most patients were alive during the observation period:

  * Alive: 1,000
  * Deceased: 163

* Several condition records had no recorded stop date, indicating potentially ongoing or chronic medical conditions.

* The dataset included both:

  * Clinical disorders
  * Social determinants of health such as stress, employment status, social isolation, and intimate partner abuse.

* Patient records ranged from birth years:

  * Earliest: 1911
  * Latest: 2021

---

# Patient Demographic Insights

## Gender Distribution

* Female patients slightly outnumbered male patients:

  * Females: 616
  * Males: 547

## Race Distribution

* White patients formed the majority of the dataset.
* Black and Asian populations were significantly smaller in comparison.

## Ethnicity Distribution

* Non-Hispanic patients dominated the dataset.

## Geographic Distribution

* Boston had the highest number of patients among all cities.
* Middlesex County contributed the largest patient population.

---

# Condition Analysis Insights

## Most Common Conditions

The most frequently recorded conditions included:

* Full-time employment (finding)
* Stress (finding)
* Part-time employment (finding)
* Social isolation (finding)
* Viral sinusitis (disorder)

This indicates that the healthcare dataset tracks not only diseases but also socioeconomic and behavioral health indicators.

## Chronic & Long-Term Conditions

Several patients experienced conditions lasting hundreds or even thousands of days, highlighting the presence of long-term chronic medical issues within the dataset.

## Social Determinants of Health

Stress, limited social contact, unemployment, and intimate partner abuse appeared repeatedly in the records, demonstrating the strong inclusion of social-health indicators alongside clinical diagnoses.

---

# Encounter & Operational Insights

## Encounter Class Distribution

The most common healthcare interactions were:

1. Wellness encounters
2. Ambulatory encounters
3. Outpatient encounters

Emergency and inpatient encounters represented a smaller but financially significant portion of the dataset.

## Most Frequent Encounter Types

Common encounter procedures included:

* General examination of patient
* Check-up encounters
* Well-child visits
* Symptom-based encounters
* Prenatal visits

## Patient Utilization Patterns

Certain patients had extremely high encounter frequencies, indicating:

* chronic healthcare utilization
* recurring treatments
* or long-term healthcare dependency

## Organization Activity

A small number of healthcare organizations handled a disproportionately large number of patient encounters, indicating concentration of healthcare activity.

---

# Financial Insights

## High-Cost Medical Conditions

The most expensive medical conditions by average claim cost included:

* Injury of kidney
* Acute respiratory distress syndrome
* Septic shock
* Sepsis
* Myocardial infarction history

These conditions generated exceptionally high healthcare costs due to critical care and intensive treatment requirements.

## High-Cost Encounter Types

Encounters related to:

* Thoracic surgery admission
* Cardiac arrest
* Stroke
* Prenatal care
* Isolation admissions

produced the highest average claim costs.

## Insurance Coverage Insights

Insurance payer coverage varied significantly between payers. A small number of payers accounted for the majority of healthcare coverage amounts across encounters.

## Patient-Level Cost Variation

Healthcare expenses differed drastically across patients:

* Some patients incurred minimal expenses.
* Others accumulated healthcare costs exceeding millions, indicating severe or chronic healthcare dependency.

---

# Joined Analysis Insights

## Disease Distribution by Gender

Gender-based condition analysis showed:

* Stress findings were almost equally distributed among males and females.
* Viral sinusitis appeared slightly more common among female patients.

## Emergency Utilization by Age Group

Emergency healthcare utilization increased with age:

* Patients aged 60+ recorded the highest emergency visit counts.
* Younger age groups showed comparatively lower emergency utilization.

## Emergency Conditions Across Age Groups

Key emergency-related conditions varied by age:

* Younger groups experienced more injuries, fractures, burns, and appendicitis.
* Older groups experienced more strokes, osteoporosis-related fractures, and cardiac events.

## Emergency Cost Patterns

Critical conditions such as:

* Sepsis
* Septic shock
* Cardiac arrest
* Myocardial infarction

generated extremely high average emergency claim costs across multiple age groups.

---

# Final Conclusion

The analysis demonstrates how healthcare datasets combine:

* patient demographics
* clinical disorders
* operational encounters
* financial claims
* and social determinants of health

to create a multidimensional healthcare analytics environment.

The project highlights important patterns in:

* healthcare utilization
* emergency care behavior
* demographic trends
* chronic conditions
* and healthcare cost distribution.

The combination of SQL-based exploration, cleaning, aggregation, and joined analysis provided meaningful business and healthcare insights from complex relational healthcare data.
