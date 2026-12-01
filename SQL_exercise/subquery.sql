SELECT company_id, name AS company_name
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = true
);



WITH company_job_count AS (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
)

SELECT company_dim.name as company_name, company_job_count.total_jobs
FROM company_dim
LEFT JOIN company_job_count ON company_dim.company_id = company_job_count.company_id
ORDER BY total_jobs DESC

-- problem #7

WITH skill_name_id AS (
    SELECT job_id, skills_job_dim.skill_id, skills
    FROM skills_job_dim
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
)


SELECT skill_name_id.skill_id, skills AS skill_name , COUNT(*) AS skill_count
FROM job_postings_fact
INNER JOIN skill_name_id ON job_postings_fact.job_id = skill_name_id.job_id
WHERE job_work_from_home = true AND job_title_short = 'Data Scientist'
GROUP BY skill_name_id.skill_id, skills
ORDER BY skill_count DESC
LIMIT 10