# HR Employee Attrition Analysis

> SQL-based analysis of 1,470 employee records to identify attrition drivers, high-risk profiles, and data-driven retention strategies using IBM HR Analytics data.

## Business Context

Employee attrition is one of the most costly challenges for organizations. This analysis examines employee demographics, compensation, satisfaction, and work patterns to answer critical HR questions and support evidence-based retention strategies.

**Business questions answered:**

1. What is the overall attrition rate and how does it vary by department?
2. Which job roles have the highest turnover risk?
3. Does overtime significantly increase attrition?
4. How do salary levels correlate with employee retention?
5. What age groups and tenure levels are most at risk?
6. Does job satisfaction predict attrition?

## Dataset

**Source:** [IBM HR Analytics Employee Attrition Dataset (Kaggle)](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

| Detail | Value |
|--------|-------|
| Total Employees | 1,470 |
| Features | 35 columns |
| Target Variable | Attrition (Yes/No) |
| Key Fields | Department, JobRole, MonthlyIncome, OverTime, JobSatisfaction, Age, YearsAtCompany |

## Tools Used

| Tool | Purpose |
|------|---------|
| **SQL Server (T-SQL)** | Data querying, conditional aggregation, demographic segmentation |
| **SSMS** | Query execution and database management |

## Analysis Structure

### Part 1: Attrition Overview
- Overall attrition rate calculation
- Department-level attrition comparison
- Job role risk ranking

### Part 2: Root Cause Analysis
- Overtime impact on attrition and satisfaction
- Leavers vs stayers profile comparison (salary, tenure, age, satisfaction)
- Job satisfaction score vs attrition correlation

### Part 3: Demographic & Compensation Insights
- Age group segmentation and risk analysis
- Salary band vs attrition rate
- Tenure-based risk windows

## Key Findings

### Overall Attrition Rate: 16.1%
Out of 1,470 employees, 237 left the company — a rate that signals the need for targeted retention efforts.

### Overtime Is the Strongest Attrition Driver
Employees working overtime have a 30.5% attrition rate vs 10.4% for those who don't — nearly 3x higher. This is the single most impactful factor in the dataset.

### Sales Department Has the Highest Turnover
Sales leads all departments with 20.6% attrition, followed by Human Resources at 19.0%. Research & Development is the most stable at 13.8%.

### Leavers Earn Significantly Less
Employees who left had an average salary of ~4,787 compared to ~6,833 for those who stayed. The ~30% salary gap strongly suggests compensation plays a key role in retention.

### Youngest Employees Are Most At Risk
The 18-24 age group shows the highest attrition rate, likely driven by lower salaries, fewer growth opportunities, and early-career job mobility.

### Low Tenure = High Risk Window
Employees with less than 2 years at the company have the highest attrition rate. The first two years represent a critical retention window.

## Recommendations

1. **Reduce mandatory overtime** — especially in Sales, where overtime + high attrition create a compounding effect
2. **Review compensation** for roles with high attrition and below-average salaries (Sales Representatives, Lab Technicians)
3. **Strengthen onboarding and early engagement** — the first 2 years are the highest-risk period
4. **Implement stay interviews** for employees in the 18-34 age range before they decide to leave
5. **Monitor satisfaction scores** as a leading indicator — low satisfaction correlates with higher attrition

## SQL Concepts Demonstrated

- Conditional aggregation (CASE WHEN + SUM)
- Percentage calculations with window functions (OVER)
- Data type conversion (CAST)
- Demographic segmentation (age groups, salary bands, tenure groups)
- Multi-metric comparison queries
- GROUP BY with computed columns

## How to Run

1. Download the [IBM HR Analytics dataset from Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
2. Import the CSV into SQL Server using SSMS Import Flat File wizard
3. Run queries from `sql/analysis_queries.sql`

## About

**Author:** Naciye Gul Aydogan  
**LinkedIn:** [linkedin.com/in/naciyegulaydogan](https://linkedin.com/in/naciyegulaydogan)

This project was created as a portfolio case study to demonstrate SQL-based HR analytics and business analysis skills.
