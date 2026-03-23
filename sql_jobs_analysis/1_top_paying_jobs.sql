SELECT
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
LIMIT 10;