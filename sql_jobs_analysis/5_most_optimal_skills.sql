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