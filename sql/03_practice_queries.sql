-- 1. View all jobs
SELECT *
FROM jobs;

-- 2. Show job title, location, and salary
SELECT job_title, job_location, salary_year_avg
FROM jobs;

-- 3. Find remote jobs
SELECT *
FROM jobs
WHERE work_mode = 'Remote';

-- 4. Find jobs with salary above 100000
SELECT job_title, salary_year_avg
FROM jobs
WHERE salary_year_avg > 100000;

-- 5. Sort jobs by highest salary
SELECT job_title, salary_year_avg
FROM jobs
ORDER BY salary_year_avg DESC;

-- 6. Count total jobs
SELECT COUNT(*) AS total_jobs
FROM jobs;

-- 7. Average salary by job title
SELECT job_title, ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM jobs
GROUP BY job_title
ORDER BY avg_salary DESC;

-- 8. Count jobs by work mode
SELECT work_mode, COUNT(*) AS total_jobs
FROM jobs
GROUP BY work_mode;

-- 9. Companies with more than 1 job posting
SELECT company_id, COUNT(*) AS total_jobs
FROM jobs
GROUP BY company_id
HAVING COUNT(*) > 1;

-- 10. Join jobs with companies
SELECT 
    j.job_title,
    c.company_name,
    j.job_location,
    j.salary_year_avg
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id;

-- 11. Join jobs with skills
SELECT 
    j.job_title,
    s.skill_name
FROM jobs j
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
ORDER BY j.job_title;

-- 12. Most demanded skills
SELECT 
    s.skill_name,
    COUNT(js.job_id) AS demand_count
FROM skills s
JOIN job_skills js
ON s.skill_id = js.skill_id
GROUP BY s.skill_name
ORDER BY demand_count DESC;

-- 13. Highest paying skills
SELECT 
    s.skill_name,
    ROUND(AVG(j.salary_year_avg), 2) AS avg_salary
FROM jobs j
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
GROUP BY s.skill_name
ORDER BY avg_salary DESC;

-- 14. CTE: Remote jobs only
WITH remote_jobs AS (
    SELECT *
    FROM jobs
    WHERE work_mode = 'Remote'
)
SELECT job_title, salary_year_avg
FROM remote_jobs
ORDER BY salary_year_avg DESC;

-- 15. Subquery: jobs paying above average salary
SELECT job_title, salary_year_avg
FROM jobs
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM jobs
);

-- 16. CASE expression
SELECT 
    job_title,
    salary_year_avg,
    CASE
        WHEN salary_year_avg >= 130000 THEN 'High Salary'
        WHEN salary_year_avg >= 90000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM jobs;

-- 17. Create view
CREATE OR REPLACE VIEW high_salary_jobs AS
SELECT 
    j.job_title,
    c.company_name,
    j.salary_year_avg
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
WHERE j.salary_year_avg > 120000;

-- 18. Use view
SELECT *
FROM high_salary_jobs;

-- 19. UNION example
SELECT job_title, job_location
FROM jobs
WHERE job_location = 'California'

UNION

SELECT job_title, job_location
FROM jobs
WHERE job_location = 'New York';

-- 20. Window function: rank jobs by salary
SELECT 
    job_title,
    company_id,
    salary_year_avg,
    RANK() OVER (ORDER BY salary_year_avg DESC) AS salary_rank
FROM jobs;