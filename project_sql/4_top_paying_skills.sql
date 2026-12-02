-- Q: What are the top skills based on salary?

SELECT skills, ROUND(AVG(salary_year_avg),1) as avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;

/*
Here's a breakdown of the results for top paying skills

- Specialized technical skills command higher salaries: Skills such as Solidity, Couchbase, Golang, and DataRobot rank among the highest-paying, suggesting that advanced technical expertise is valuable in Data Analyst roles.

- AI and infrastructure are key trends: Machine learning tools (PyTorch, TensorFlow, Keras, and Hugging Face) and infrastructure tools (Terraform, VMware, Ansible) feature prominently, highlighting the growing overlap between analytics, AI, and engineering.

- Be cautious with salary outliers: SVN has an unusually high average salary of $400,000, far above the other skills. This may reflect a small number of job postings, so posting counts should be considered before drawing conclusions.

[
  {
    "skills": "svn",
    "avg_salary": "400000.0"
  },
  {
    "skills": "solidity",
    "avg_salary": "179000.0"
  },
  {
    "skills": "couchbase",
    "avg_salary": "160515.0"
  },
  {
    "skills": "datarobot",
    "avg_salary": "155485.5"
  },
  {
    "skills": "golang",
    "avg_salary": "155000.0"
  },
  {
    "skills": "mxnet",
    "avg_salary": "149000.0"
  },
  {
    "skills": "dplyr",
    "avg_salary": "147633.3"
  },
  {
    "skills": "vmware",
    "avg_salary": "147500.0"
  },
  {
    "skills": "terraform",
    "avg_salary": "146733.8"
  },
  {
    "skills": "twilio",
    "avg_salary": "138500.0"
  },
  {
    "skills": "gitlab",
    "avg_salary": "134126.0"
  },
  {
    "skills": "kafka",
    "avg_salary": "129999.2"
  },
  {
    "skills": "puppet",
    "avg_salary": "129820.0"
  },
  {
    "skills": "keras",
    "avg_salary": "127013.3"
  },
  {
    "skills": "pytorch",
    "avg_salary": "125226.2"
  },
  {
    "skills": "perl",
    "avg_salary": "124685.8"
  },
  {
    "skills": "ansible",
    "avg_salary": "124370.0"
  },
  {
    "skills": "hugging face",
    "avg_salary": "123950.0"
  },
  {
    "skills": "tensorflow",
    "avg_salary": "120646.8"
  },
  {
    "skills": "cassandra",
    "avg_salary": "118406.7"
  },
  {
    "skills": "notion",
    "avg_salary": "118091.7"
  },
  {
    "skills": "atlassian",
    "avg_salary": "117965.6"
  },
  {
    "skills": "bitbucket",
    "avg_salary": "116711.8"
  },
  {
    "skills": "airflow",
    "avg_salary": "116387.3"
  },
  {
    "skills": "scala",
    "avg_salary": "115479.5"
  }
]
*/


SELECT skills, ROUND(AVG(salary_year_avg),1) as avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Scientist' AND salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;

/*
Here's a breakdown of the results for top paying skills

- Specialized skills are associated with higher salaries: Asana ($215,477) and Airtable ($201,143) lead the list, followed by Red Hat and Watson. This suggests that expertise in specialized platforms and technologies is valuable in higher-paying Data Scientist roles.

- Diverse technical skills are in demand: The list includes AI and machine learning tools (Watson, Hugging Face, Theano), data technologies (Neo4j, DynamoDB, BigQuery, Airflow), and programming languages (Elixir, Lua, Haskell). This highlights the broad technical skill set associated with higher-paying roles.

- Data science extends beyond traditional analytics: Tools such as RShiny, Unity, Unreal, and Solidity suggest overlap with application development, interactive visualization, and specialized software engineering. This points to the value of combining data science expertise with skills from other technical fields.
[
  {
    "skills": "asana",
    "avg_salary": "215477.4"
  },
  {
    "skills": "airtable",
    "avg_salary": "201142.9"
  },
  {
    "skills": "redhat",
    "avg_salary": "189500.0"
  },
  {
    "skills": "watson",
    "avg_salary": "187417.1"
  },
  {
    "skills": "elixir",
    "avg_salary": "170823.6"
  },
  {
    "skills": "lua",
    "avg_salary": "170500.0"
  },
  {
    "skills": "slack",
    "avg_salary": "168218.8"
  },
  {
    "skills": "solidity",
    "avg_salary": "166979.9"
  },
  {
    "skills": "ruby on rails",
    "avg_salary": "166500.0"
  },
  {
    "skills": "rshiny",
    "avg_salary": "166436.2"
  },
  {
    "skills": "notion",
    "avg_salary": "165636.4"
  },
  {
    "skills": "objective-c",
    "avg_salary": "164500.0"
  },
  {
    "skills": "neo4j",
    "avg_salary": "163971.1"
  },
  {
    "skills": "dplyr",
    "avg_salary": "163111.1"
  },
  {
    "skills": "hugging face",
    "avg_salary": "160867.7"
  },
  {
    "skills": "dynamodb",
    "avg_salary": "160581.1"
  },
  {
    "skills": "haskell",
    "avg_salary": "157500.0"
  },
  {
    "skills": "unity",
    "avg_salary": "156881.3"
  },
  {
    "skills": "airflow",
    "avg_salary": "155878.4"
  },
  {
    "skills": "codecommit",
    "avg_salary": "154683.5"
  },
  {
    "skills": "unreal",
    "avg_salary": "153278.3"
  },
  {
    "skills": "theano",
    "avg_salary": "153133.4"
  },
  {
    "skills": "zoom",
    "avg_salary": "151676.9"
  },
  {
    "skills": "bigquery",
    "avg_salary": "149291.7"
  },
  {
    "skills": "atlassian",
    "avg_salary": "148714.6"
  }
]
*/