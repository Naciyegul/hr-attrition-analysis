-- ============================================================
-- HR Employee Attrition Analysis
-- Author: Naciye Gul Aydogan
-- Tool: SQL Server (SSMS)
-- Dataset: IBM HR Analytics Employee Attrition (Kaggle)
-- ============================================================


-- ============================================================
-- PART 1: ATTRITION OVERVIEW
-- Purpose: Understanding overall employee turnover patterns
-- ============================================================


-- 1.1 Overall Attrition Rate
SELECT 
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY Attrition;


-- 1.2 Attrition by Department
SELECT 
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY Department
ORDER BY attrition_rate DESC;


-- 1.3 Attrition by Job Role
SELECT 
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate,
    ROUND(AVG(CAST(MonthlyIncome AS FLOAT)), 0) AS avg_salary
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY JobRole
ORDER BY attrition_rate DESC;


-- ============================================================
-- PART 2: ROOT CAUSE ANALYSIS
-- Purpose: Identifying what drives employees to leave
-- ============================================================


-- 2.1 Overtime Impact on Attrition
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate,
    ROUND(AVG(CAST(JobSatisfaction AS FLOAT)), 2) AS avg_satisfaction
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY OverTime;


-- 2.2 Leavers vs Stayers Comparison
SELECT 
    Attrition,
    ROUND(AVG(CAST(MonthlyIncome AS FLOAT)), 0) AS avg_salary,
    ROUND(AVG(CAST(YearsAtCompany AS FLOAT)), 1) AS avg_tenure,
    ROUND(AVG(CAST(Age AS FLOAT)), 1) AS avg_age,
    ROUND(AVG(CAST(JobSatisfaction AS FLOAT)), 2) AS avg_satisfaction
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY Attrition;


-- 2.3 Job Satisfaction vs Attrition
SELECT 
    JobSatisfaction AS satisfaction_score,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- ============================================================
-- PART 3: DEMOGRAPHIC & COMPENSATION INSIGHTS
-- Purpose: Data-driven recommendations for HR strategy
-- ============================================================


-- 3.1 Age Group Analysis
SELECT 
    CASE 
        WHEN CAST(Age AS INT) < 25 THEN '18-24'
        WHEN CAST(Age AS INT) < 35 THEN '25-34'
        WHEN CAST(Age AS INT) < 45 THEN '35-44'
        WHEN CAST(Age AS INT) < 55 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate,
    ROUND(AVG(CAST(MonthlyIncome AS FLOAT)), 0) AS avg_salary
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY 
    CASE 
        WHEN CAST(Age AS INT) < 25 THEN '18-24'
        WHEN CAST(Age AS INT) < 35 THEN '25-34'
        WHEN CAST(Age AS INT) < 45 THEN '35-44'
        WHEN CAST(Age AS INT) < 55 THEN '45-54'
        ELSE '55+'
    END
ORDER BY age_group;


-- 3.2 Salary Band vs Attrition
SELECT 
    CASE 
        WHEN CAST(MonthlyIncome AS INT) < 3000 THEN '1. Under 3K'
        WHEN CAST(MonthlyIncome AS INT) < 5000 THEN '2. 3K-5K'
        WHEN CAST(MonthlyIncome AS INT) < 8000 THEN '3. 5K-8K'
        WHEN CAST(MonthlyIncome AS INT) < 12000 THEN '4. 8K-12K'
        ELSE '5. 12K+'
    END AS salary_band,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY 
    CASE 
        WHEN CAST(MonthlyIncome AS INT) < 3000 THEN '1. Under 3K'
        WHEN CAST(MonthlyIncome AS INT) < 5000 THEN '2. 3K-5K'
        WHEN CAST(MonthlyIncome AS INT) < 8000 THEN '3. 5K-8K'
        WHEN CAST(MonthlyIncome AS INT) < 12000 THEN '4. 8K-12K'
        ELSE '5. 12K+'
    END
ORDER BY salary_band;


-- 3.3 Tenure Risk Analysis
SELECT 
    CASE 
        WHEN CAST(YearsAtCompany AS INT) < 2 THEN '1. 0-1 years'
        WHEN CAST(YearsAtCompany AS INT) < 5 THEN '2. 2-4 years'
        WHEN CAST(YearsAtCompany AS INT) < 10 THEN '3. 5-9 years'
        ELSE '4. 10+ years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS attrition_rate
FROM WA_Fn_UseC_HR_Employee_Attrition
GROUP BY 
    CASE 
        WHEN CAST(YearsAtCompany AS INT) < 2 THEN '1. 0-1 years'
        WHEN CAST(YearsAtCompany AS INT) < 5 THEN '2. 2-4 years'
        WHEN CAST(YearsAtCompany AS INT) < 10 THEN '3. 5-9 years'
        ELSE '4. 10+ years'
    END
ORDER BY tenure_group;
