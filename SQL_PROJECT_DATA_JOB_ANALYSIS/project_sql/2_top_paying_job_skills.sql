/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest-paying Data Analyst jobs from first query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certain skills,
    helping job seekers understand which skills to develop that align with top salaries
*/


WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)



SELECT
    top_paying_jobs.*,
    skills
FROM
    top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;








/*

The postings strongly emphasize a core modern analytics stack:

SQL (8 mentions)
The most consistently requested skill.
Indicates that database querying and data extraction remain the foundation of data analyst work.
SQL appears in nearly every role, making it the “must-have” technical skill.
Python (7 mentions)
Almost as common as SQL.
Shows growing demand for automation, scripting, and advanced analytics.
Frequently paired with libraries/tools like Pandas.
Tableau (6 mentions)
Visualization and dashboarding are highly valued.
Suggests employers want analysts who can communicate insights visually.
*/






