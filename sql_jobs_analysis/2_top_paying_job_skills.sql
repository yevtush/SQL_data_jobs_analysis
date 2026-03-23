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
        job_postings_fact.job_location = 'Anywhere' AND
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