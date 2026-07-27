# Healthcare Patient Analysis - Python EDA Insights

## Overview

This analysis was performed using Python (Pandas, NumPy, Matplotlib, and Seaborn) on healthcare patient records consisting of:

- Patients Dataset
- Conditions Dataset
- Encounters Dataset

The datasets were cleaned, transformed, merged into a master dataset, and analyzed to identify patterns in healthcare utilization, patient demographics, medical conditions, and healthcare costs.

---

# Dataset Summary

| Dataset | Records |
|----------|----------|
| Patients | 1,163 |
| Conditions | 38,094 |
| Encounters | 61,459 |
| Master Dataset | 38,094 |

---

# Data Cleaning & Feature Engineering

The following preprocessing steps were performed:

### Conditions Dataset
- Converted START and STOP columns to datetime format.
- Created:
  - `is_ongoing`
  - `condition_duration_days`

### Encounters Dataset
- Converted START and STOP columns to datetime format.
- Created:
  - `encounter_duration_hours`
  - `cost_category`

### Patients Dataset
- Converted BIRTHDATE and DEATHDATE to datetime format.
- Created:
  - `age`
  - `age_group`
  - `is_deceased`
- Handled missing values in:
  - ZIP
  - MARITAL
- Removed sensitive and non-analytical columns:
  - SSN
  - PASSPORT
  - DRIVERS
  - ADDRESS
  - LAT
  - LON
  - PREFIX
  - SUFFIX
  - MAIDEN

---

# Exploratory Data Analysis

## Patient Age Distribution

| Age Group | Patients |
|------------|----------|
| 60+ | 371 |
| 36-60 | 353 |
| 18-35 | 264 |
| 0-17 | 175 |

### Insight
The majority of patients belong to adult and senior age groups, indicating greater healthcare utilization among older populations.

---

## Gender Distribution

| Gender | Count |
|----------|-------|
| Female | 616 |
| Male | 547 |

### Insight
The dataset contains a balanced representation of both genders, allowing fair demographic comparisons.

---

## Most Common Medical Conditions

| Condition | Records |
|------------|----------|
| Full-time employment | 13,805 |
| Stress | 5,137 |
| Part-time employment | 2,426 |
| Social isolation | 1,243 |
| Viral sinusitis | 1,233 |

### Insight
Many high-frequency records relate to social and behavioral determinants of health rather than traditional diseases, emphasizing the impact of lifestyle and mental well-being on healthcare outcomes.

---

## Encounter Class Distribution

| Encounter Class | Count |
|-----------------|--------|
| Wellness | 24,038 |
| Ambulatory | 20,124 |
| Outpatient | 10,837 |
| Urgent Care | 2,564 |
| Emergency | 2,168 |
| Inpatient | 1,728 |

### Insight
Routine wellness and ambulatory visits dominate healthcare interactions, while emergency and inpatient visits represent a smaller but more resource-intensive segment.

---

## Healthcare Cost Distribution

### Summary Statistics

| Metric | Value |
|----------|----------|
| Average Claim Cost | $4,149 |
| Median Claim Cost | $786 |
| Maximum Claim Cost | $873,646 |

### Insight
Healthcare costs are highly skewed. A small number of expensive encounters account for a large share of total healthcare spending.

---

# Master Dataset Analysis

A master analytical dataset was created by joining:

- Conditions
- Encounters
- Patients

This enabled cross-functional analysis involving demographics, diseases, encounters, and costs.

---

# Cost Analysis

## Most Expensive Medical Conditions

| Condition | Average Claim Cost |
|------------|-------------------|
| Injury of kidney | $284,855 |
| Acute respiratory distress syndrome | $232,213 |
| Septic shock | $193,574 |
| Sepsis | $112,589 |
| Myocardial infarction | $75,433 |

### Insight
Severe and life-threatening conditions generate significantly higher healthcare costs compared to routine medical conditions.

---

## Emergency Visits by Age Group

| Age Group | Emergency Visits |
|------------|----------------|
| 60+ | 511 |
| 36-60 | 404 |
| 18-35 | 257 |
| 0-17 | 98 |

### Insight
Emergency healthcare utilization increases substantially with age. Senior citizens account for the highest number of emergency visits.

---

## Average Claim Cost by Age Group

| Age Group | Avg Claim Cost |
|------------|---------------|
| 18-35 | $4,250 |
| 36-60 | $3,968 |
| 60+ | $3,904 |
| 0-17 | $1,287 |

### Insight
Young adults (18–35) unexpectedly generate the highest average claim costs despite having fewer emergency visits than seniors.

---

## Average Claim Cost by Gender

| Gender | Avg Claim Cost |
|----------|--------------|
| Female | $4,167 |
| Male | $3,638 |

### Insight
Female patients incur slightly higher average healthcare costs than male patients.

---

## Geographic Cost Analysis

### Top Counties by Average Claim Cost

| County | Avg Claim Cost |
|----------|---------------|
| Hampden County | $5,650 |
| Suffolk County | $5,281 |
| Bristol County | $4,798 |
| Barnstable County | $4,344 |
| Norfolk County | $3,803 |

### Insight
Healthcare spending varies considerably across counties, suggesting regional differences in healthcare demand and service utilization.

---

# Key Findings

1. Adult and senior populations represent the majority of healthcare consumers.
2. Wellness and ambulatory visits account for most healthcare encounters.
3. Healthcare costs are highly concentrated among a small number of severe conditions.
4. Emergency service utilization rises significantly with age.
5. Female patients generate slightly higher average healthcare costs.
6. Social determinants such as stress, employment status, and social isolation appear frequently in patient records.
7. Geographic disparities exist in healthcare spending across counties.
8. Critical conditions such as kidney injuries, sepsis, and respiratory distress drive exceptionally high treatment costs.

---

# Conclusion

The Python analysis successfully transformed raw healthcare records into a unified analytical dataset and uncovered meaningful patterns in patient demographics, healthcare utilization, disease prevalence, emergency care demand, and healthcare spending.

The findings provide valuable insights that can support healthcare planning, resource allocation, cost optimization, and population health management.