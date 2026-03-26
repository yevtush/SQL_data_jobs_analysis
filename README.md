# Project Description
In this project, I analyzed job postings for data analyst roles to determine which skills offer the best return on investment. The focus was on identifying skills that are both highly demanded by employers and associated with higher salaries.
# Tools I used 
This project was built using a combination of tools for data extraction, analysis, and version control:
- SQL — used to query and transform the dataset, perform aggregations, and extract insights
- PostgreSQL — served as the database for storing and managing job posting data
- Visual Studio Code — used as the development environment for writing and executing SQL queries
- Git & GitHub — used for version control, project tracking, and sharing the work
# The analysis
## Top 10 Highest-Paying Data Analyst Roles
```
SELECT
    job_postings_fact.job_title_short AS job_tile,
    company_dim.name AS company_name,
    job_postings_fact.salary_year_avg AS yearly_salary,
    job_postings_fact.job_schedule_type AS schedule_type
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst' AND
    job_postings_fact.salary_year_avg IS NOT NULL
ORDER BY yearly_salary DESC
LIMIT 10;
```
This query retrieves the highest-paying Data Analyst job postings by filtering for roles with available salary data, joining company information, and sorting the results in descending order of annual salary. It highlights the top opportunities along with company names and job schedule types.
## Skills Required for Top-Paying Data Analyst Roles
```
WITH top_paying_jobs AS(
    SELECT
        job_postings_fact.job_id AS id,
        job_postings_fact.job_title_short AS job_tile,
        company_dim.name AS company_name,
        job_postings_fact.salary_year_avg AS yearly_salary,
        job_postings_fact.job_schedule_type AS schedule_type
    FROM job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_postings_fact.job_title_short = 'Data Analyst' AND
        job_postings_fact.salary_year_avg IS NOT NULL
    ORDER BY yearly_salary DESC
    LIMIT 10
)

SELECT
    top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.id = skills_job_dim.job_id
LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY yearly_salary DESC
```
This query builds on the previous analysis by first selecting the top 10 highest-paying Data Analyst jobs, then joining them with skills data to identify which skills are required for these roles. It provides insight into the specific competencies associated with the highest salaries.
## Most In-Demand Skills for Data Analysts
```
SELECT
    skills_dim.skills AS skill,
    COUNT(*) AS number_of_jobs
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_postings_fact.job_title_short = 'Data Analyst'
GROUP BY skill
ORDER BY number_of_jobs DESC
LIMIT 10;
```
This query identifies the most frequently requested skills in Data Analyst job postings by counting how often each skill appears across all listings. The results are grouped and ranked to highlight the top 10 most in-demand skills.
## Highest-Paying Skills for Data Analysts
```
SELECT
    skills_dim.skills AS skill,
    ROUND(AVG(job_postings_fact.salary_year_avg), 2) AS avg_yearly_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst' AND
    job_postings_fact.salary_year_avg IS NOT NULL
GROUP BY skill
ORDER BY avg_yearly_salary DESC;
```
This query calculates the average salary associated with each skill by linking job postings to their required skills and averaging the reported salaries. It highlights which skills are tied to higher-paying Data Analyst roles, helping identify the most valuable skills in terms of compensation.
## Most Valuable Skills: High Demand & High Salary
```
WITH top_demand_skills AS (
    SELECT
        skills_dim.skill_id AS id,
        skills_dim.skills AS skill,
        COUNT(*) AS number_of_jobs
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_postings_fact.job_title_short = 'Data Analyst'
    GROUP BY id
), top_paying_skills AS (
    SELECT
        skills_dim.skill_id AS id,
        skills_dim.skills AS skill,
        ROUND(AVG(job_postings_fact.salary_year_avg), 2) AS avg_yearly_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_postings_fact.job_title_short = 'Data Analyst' AND
        job_postings_fact.salary_year_avg IS NOT NULL
    GROUP BY id
)

SELECT
    top_demand_skills.skill,
    top_demand_skills.number_of_jobs,
    top_paying_skills.avg_yearly_salary
FROM top_demand_skills
INNER JOIN top_paying_skills ON top_demand_skills.id = top_paying_skills.id
ORDER BY 
    top_demand_skills.number_of_jobs DESC,
    top_paying_skills.avg_yearly_salary DESC;
```
This query combines two perspectives — skill demand and salary — to identify the most valuable skills for Data Analysts. It first calculates how frequently each skill appears in job postings and then computes the average salary associated with those skills. By joining these results, it highlights skills that are both highly sought-after and well-compensated.
## Results
| skill | number_of_jobs | avg_yearly_salary |
| ------------- | ------------- | ------------- |
| sql  | 92628  | 96435.33  |
| excel  | 67031  | 86418.9  |
| python  | 57326  | 101511.85  |
| tableau  | 46554  | 97978.08  |
| power bi  | 39468  | 92323.6  |
