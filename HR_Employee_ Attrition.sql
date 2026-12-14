/* 
==========================================
PROJECT: HR EMPLOYEE ATTRITION ANALYSIS
SECTION: DATA CLEANING
DATABASE: HR_Analytics.db
TOOL: SQLite / DBeaver
==========================================

TABLE OF CONTENTS

SECTION 1: DATA EXPLORATION AND UNDERSTANDING
    ACTIVITY 1.1: PREVIEW DATASET
    ACTIVITY 1.2: COUNT EMPLOYEE RECORDS
    ACTIVITY 1.3: INSPECT TABLE STRUCTURE

SECTION 2: DATA CLEANING AND QUALITY CHECKS
    CHECK 2.1: DUPLICATE EMPLOYEE NUMBERS
    CHECK 2.2: MISSING VALUES
    CHECK 2.3: INVESTIGATING AGE VALUES
    CHECK 2.4: INVESTIGATING MONTHLY INCOME
    CHECK 2.5: INVESTIGATING YEARS AT COMPANY
        CHECK 2.5a: FOLLOW-UP INVESTIGATION 
        ON MAXIMUM TENURE

SECTION 3: CATEGORICAL DATA VALIDATION
    CHECK 3.1: GENDER
    CHECK 3.2: ATTRITION
    CHECK 3.3: DEPARTMENT
    CHECK 3.4: JOB ROLE
    CHECK 3.5: MARITAL STATUS
    CHECK 3.6: BUSINESS TRAVEL

SECTION 4: TEXT CLEANING AND STANDARDISATION
    PRACTICAL DEMONSTRATION: TEXT CLEANING
        EXERCISE 4.1: CREATE TEST DATA
        EXERCISE 4.2: UPPER, TRIM & REPLACE

SECTION 5: CREATE WORKING COPY OF ORIGINAL DATASET

==========================================



==========================================
SECTION 1: DATA EXPLORATION AND UNDERSTANDING
==========================================

==========================================
ACTIVITY 1.1: PREVIEW DATASET

OBJECTIVE: 
Understand the structure and contents 
of the HR_Employee_Attrition dataset.

SQL SKILLS: 
- SELECT statement
- FROM
- LIMIT

FINDINGS:: Query returned 5 data entries
for all 35 columns 
==========================================
*/

SELECT *
FROM
	HR_Employee_Attrition
LIMIT 
	5;




/*
==========================================
ACTIVITY 1.2: COUNT EMPLOYEE RECORDS

OBJECTIVE: Confirm how many employee 
records are available for analysis.

SQL SKILLS: 
- SELECT statement
- COUNT () aggregate function
- Column Alias (AS)

FINDINGS: The data set contains 1,470
employee records.
==========================================
*/

SELECT 
	COUNT(*) AS Employee_Records
FROM
	HR_Employee_Attrition;




/*
==========================================
ACTIVITY 1.3: INSPECT TABLE STRUCTURE

OBJECTIVE: Confirm what columns exists 
and their data types.

SQL SKILLS: 
- PRAGMA statement
- Table metadata inspection
- Data type identification

FINDINGS: 
The dataset contains INTEGER and 
VARCHAR data types. No primary key is 
formally defined in the table.
==========================================
*/

PRAGMA table_info(HR_Employee_Attrition);





/*
==========================================
SECTION 2: DATA CLEANING AND QUALITY CHECKS
==========================================

==========================================
CHECK 2.1: DUPLICATE EMPLOYEE NUMBERS

PURPOSE: 
Identify any duplicate employee numbers in the
data set.

SQL Skills: 
- GROUP BY 
- HAVING clause 
- COUNT () aggregate function

EXPECTED OUTCOME: 
No duplicate employee numbers.

FINDINGs:
No duplicates found.
==========================================
*/

SELECT 
	EmployeeNumber
FROM 
	HR_Employee_Attrition
GROUP BY
	EmployeeNumber 
HAVING 
	COUNT (EmployeeNumber) > 1;




/*
==========================================
CHECK 2.2: MISSING VALUES

PURPOSE: Identify NULL values across all 35 columns
to assess dataset completeness.

SQL SKILLS: 
- SELECT statement
- COUNT() aggregate function
- Column aliases (AS)
- NULL value identification

EXPECTED OUTCOME:
More precisely, say no NULL values were found. 
Empty strings are not detected by this check.

FINDINGS:

All 35 columns returned 0 NULL values.

The dataset contains no missing values based
on the NULL checks performed.

No NULL value treatment is required.
==========================================
*/

SELECT
    COUNT(*) - COUNT(Age) AS Missing_Age,
    COUNT(*) - COUNT(Attrition) AS Missing_Attrition,
    COUNT(*) - COUNT(BusinessTravel) AS Missing_BusinessTravel,
    COUNT(*) - COUNT(DailyRate) AS Missing_DailyRate,
    COUNT(*) - COUNT(Department) AS Missing_Department,
    COUNT(*) - COUNT(DistanceFromHome) AS Missing_DistanceFromHome,
    COUNT(*) - COUNT(Education) AS Missing_Education,
    COUNT(*) - COUNT(EducationField) AS Missing_EducationField,
    COUNT(*) - COUNT(EmployeeCount) AS Missing_EmployeeCount,
    COUNT(*) - COUNT(EmployeeNumber) AS Missing_EmployeeNumber,
    COUNT(*) - COUNT(EnvironmentSatisfaction) AS Missing_EnvironmentSatisfaction,
    COUNT(*) - COUNT(Gender) AS Missing_Gender,
    COUNT(*) - COUNT(HourlyRate) AS Missing_HourlyRate,
    COUNT(*) - COUNT(JobInvolvement) AS Missing_JobInvolvement,
    COUNT(*) - COUNT(JobLevel) AS Missing_JobLevel,
    COUNT(*) - COUNT(JobRole) AS Missing_JobRole,
    COUNT(*) - COUNT(JobSatisfaction) AS Missing_JobSatisfaction,
    COUNT(*) - COUNT(MaritalStatus) AS Missing_MaritalStatus,
    COUNT(*) - COUNT(MonthlyIncome) AS Missing_MonthlyIncome,
    COUNT(*) - COUNT(MonthlyRate) AS Missing_MonthlyRate,
    COUNT(*) - COUNT(NumCompaniesWorked) AS Missing_NumCompaniesWorked,
    COUNT(*) - COUNT(Over18) AS Missing_Over18,
    COUNT(*) - COUNT(OverTime) AS Missing_OverTime,
    COUNT(*) - COUNT(PercentSalaryHike) AS Missing_PercentSalaryHike,
    COUNT(*) - COUNT(PerformanceRating) AS Missing_PerformanceRating,
    COUNT(*) - COUNT(RelationshipSatisfaction) AS Missing_RelationshipSatisfaction,
    COUNT(*) - COUNT(StandardHours) AS Missing_StandardHours,
    COUNT(*) - COUNT(StockOptionLevel) AS Missing_StockOptionLevel,
    COUNT(*) - COUNT(TotalWorkingYears) AS Missing_TotalWorkingYears,
    COUNT(*) - COUNT(TrainingTimesLastYear) AS Missing_TrainingTimesLastYear,
    COUNT(*) - COUNT(WorkLifeBalance) AS Missing_WorkLifeBalance,
    COUNT(*) - COUNT(YearsAtCompany) AS Missing_YearsAtCompany,
    COUNT(*) - COUNT(YearsInCurrentRole) AS Missing_YearsInCurrentRole,
    COUNT(*) - COUNT(YearsSinceLastPromotion) AS Missing_YearsSinceLastPromotion,
    COUNT(*) - COUNT(YearsWithCurrManager) AS Missing_YearsWithCurrManager
FROM
    HR_Employee_Attrition;




/*
==========================================
CHECK 2.3: INVESTIGATING AGE VALUES

PURPOSE:
Assess the distribution and range of employee ages
to identify potentially unrealistic values.

SQL SKILLS:
- AVG() aggregate function
- MIN() aggregate function
- MAX() aggregate function
- Column aliases (AS)

EXPECTED OUTCOME:
Employee ages should fall within a realistic
working age range.

FINDINGS:
- Average employee age: 36
- Minimum employee age: 18
- Maximum employee age: 60

The observed age range is plausible for an
employee dataset. No obviously unrealistic
age values were identified.
==========================================
*/

SELECT 
	AVG(Age) AS Average_Age,
	MIN(Age) AS Minimum_Age,
	MAX(Age) AS Maximum_Age
FROM HR_Employee_Attrition;




/*
==========================================
CHECK 2.4: INVESTIGATING MONTHLY INCOME

PURPOSE:
Assess the range of employee monthly incomes
to identify potentially unusual or unrealistic values.

SQL SKILLS:
- AVG() aggregate function
- MIN() aggregate function
- MAX() aggregate function
- Column aliases (AS)

EXPECTED OUTCOME:
Monthly income values should fall within
a plausible compensation range.

FINDINGS:
- Average monthly income: 6,502
- Minimum monthly income: 1,000
- Maximum monthly income: 19,000

The observed income range appears plausible.
No immediately unrealistic values were identified.
==========================================
*/

SELECT 
	AVG(MonthlyIncome) AS Average_MonthlyIncome,
	MIN(MonthlyIncome) AS Minimum_MonthlyIncome,
	MAX(MonthlyIncome) AS Maximum_MonthlyIncome
FROM HR_Employee_Attrition;




/*
==========================================
CHECK 2.5: INVESTIGATING YEARS AT COMPANY

PURPOSE:
Assess employee tenure to identify potentially
unusual or unrealistic values.

SQL SKILLS:
- AVG() aggregate function
- MIN() aggregate function
- MAX() aggregate function
- Column aliases (AS)

EXPECTED OUTCOME:
Employee tenure should fall within a plausible
employment duration.

FINDINGS:
- Average years at company: 7
- Minimum years at company: 0
- Maximum years at company: 40

The maximum tenure of 40 years was flagged
for further investigation.
==========================================
*/

SELECT 
	AVG(YearsAtCompany) AS Average_YearsAtCompany,
	MIN(YearsAtCompany) AS Minimum_YearsAtCompany,
	MAX(YearsAtCompany) AS Maximum_YearsAtCompany
FROM HR_Employee_Attrition;




/*
==========================================
CHECK 2.5a: FOLLOW-UP INVESTIGATION ON MAXIMUM TENURE

PURPOSE:
Investigate the employee record associated with
the maximum tenure of 40 years.

SQL SKILLS:
- SELECT statement
- Column aliases (AS)
- WHERE clause
- Record filtering

FINDINGS:
Only one employee was recorded with 40 years
of service at the company. The employee holds
Job Level 3.

The tenure is unusual but potentially plausible.

ACTION:
Record retained. No correction required.
==========================================
*/


SELECT 
	EmployeeNumber AS Employee_ID,
	JobRole AS Job_Role,
	JobLevel AS Job_Level,
	MonthlyIncome AS Monthly_Salary,
	YearsAtCompany AS Years_At_Company
FROM 
	HR_Employee_Attrition
WHERE
	YearsAtCompany = 40;
	

	

/*	
==========================================
CHECK 3: CATEGORICAL DATA VALIDATION

CHECK 3.1: GENDER

PURPOSE:
Identify the unique gender categories in the dataset
to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: Female and Male gender categories confirmed,
no unexpected or inconsistent values were found.
==========================================
*/


SELECT 
	DISTINCT Gender
FROM 
	HR_Employee_Attrition;




/*	
==========================================
CHECK 3.2: ATTRITION

PURPOSE:
Identify the unique attrition categories in the dataset
to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: 'Yes' and 'No' attrition response was
returned by the query. No unexpected or 
inconsistent values were found
==========================================
*/
	
SELECT 
	DISTINCT Attrition
FROM 
	HR_Employee_Attrition;




/*	
==========================================
CHECK 3.3: DEPARTMENT

PURPOSE:
Identify the unique department categories in the dataset
to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: Query retured valid department categories:
- Sales
- Research & Development 
- Human Resources
==========================================
*/

SELECT 
	DISTINCT Department 
FROM 
	HR_Employee_Attrition;




/*	
==========================================
CHECK 3.4: JOB ROLE

PURPOSE:
Identify the unique job role categories in the dataset
to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: Query returned valid job role categories:
- Sales Executive 
- Research Scientist
- Laboratory Technician
- Manufacturing Director
- Healthcare Representative
- Manager
- Sales Representative
- Research Director
- Human Resources
==========================================
*/

SELECT 
	DISTINCT JobRole 
FROM 
	HR_Employee_Attrition;


	

/*	
==========================================
CHECK 3.5: MARITAL STATUS

PURPOSE:
Identify the unique marital status categories in the
dataset to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: Query returned valid marital status 
categories:
- Single
- Married
- Divorced
==========================================
*/

SELECT 
	DISTINCT MaritalStatus 
FROM 
	HR_Employee_Attrition;




/*	
==========================================
CHECK 3.6: BUSINESS TRAVEL

PURPOSE:
Identify the unique business travel categories in the
dataset to check for unexpected or inconsistent values.

SQL SKILLS:
- SELECT statement
- DISTINCT keyword

FINDINGS: Query returned business travel 
categories:
- Travel_Rarely
- Travel_Frequently
- Non-Travel
==========================================
*/

SELECT 
	DISTINCT BusinessTravel 
FROM 
	HR_Employee_Attrition;


	

/*	
==========================================
CHECK 4: TEXT CLEANING AND STANDARDISATION

PURPOSE:
Identify and address potential inconsistencies in
text formatting and spelling.

SQL FUNCTIONS:
- TRIM()
- UPPER()
- REPLACE()
- LENGTH()

FINDINGS:
No obvious text inconsistencies were identified
during the categorical validation checks.
==========================================




==========================================
PRACTICAL DEMONSTRATION: TEXT CLEANING

NOTE:
Five test records will be deliberately created
containing inconsistent text entries, including:

- Unnecessary spaces
- Inconsistent capitalisation
- Spelling errors

OBJECTIVE:
To demonstrate SQL text-cleaning and
standardisation techniques using a separate
temporary test table.

IMPORTANT:
These test records are created for learning
and demonstration purposes only. They will
not affect the original HR dataset.
==========================================

==========================================
EXERCISE 4.1: CREATE TEST DATA
==========================================
*/

CREATE TEMP TABLE Department_Test
	(Department TEXT);
INSERT INTO Department_Test (Department)
VALUES
    ('Sales'),
    (' sales '),
    ('Slaes'),
    ('RESEARCH & DEVELOPMENT'),
    ('Human Resources ');
SELECT *
FROM Department_Test;




/*
==========================================
EXERCISE 4.2: UPPER, TRIM & REPLACE
==========================================
*/

SELECT 
	Department,
	UPPER (
		TRIM (
			Replace (Department,'Slaes', 'Sales'))) AS 'Cleaned_Department',
	LENGTH (Department)
FROM 
	Department_Test;




/*
==========================================
SECTION 5: CREATE WORKING COPY OF ORIGINAL DATASET

OBJECTIVE:
Create a separate working copy of the original
HR employee attrition dataset for subsequent
data cleaning and transformation.

OUTCOME:
New table created:
HR_Employee_Attrition_Cleaned
==========================================
 */


CREATE TABLE HR_Employee_Attrition_Cleaned AS
SELECT *
FROM HR_Employee_Attrition;

SELECT COUNT(*) AS Total_Rows
FROM HR_Employee_Attrition_Cleaned;

