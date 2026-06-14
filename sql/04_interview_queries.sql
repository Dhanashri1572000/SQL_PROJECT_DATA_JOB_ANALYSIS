-- 1. Top 5 highest paying jobs
SELECT 
    j.job_title,
    c.company_name,
    j.salary_year_avg
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
ORDER BY j.salary_year_avg DESC
LIMIT 5;

-- 2. Which company has the most job postings?
SELECT 
    c.company_name,
    COUNT(j.job_id) AS total_jobs
FROM companies c
JOIN jobs j
ON c.company_id = j.company_id
GROUP BY c.company_name
ORDER BY total_jobs DESC;

-- 3. Which skills are required for Data Analyst jobs?
SELECT DISTINCT
    s.skill_name
FROM jobs j
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
WHERE j.job_title ILIKE '%Data Analyst%';

-- 4. Average salary by work mode
SELECT 
    work_mode,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM jobs
GROUP BY work_mode
ORDER BY avg_salary DESC;

-- 5. Jobs posted each month
SELECT 
    DATE_TRUNC('month', job_posted_date) AS posted_month,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY posted_month
ORDER BY posted_month;

-- 6. Find companies hiring SQL-related roles
SELECT DISTINCT
    c.company_name,
    j.job_title
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
WHERE j.job_title ILIKE '%SQL%';

-- 7. Find jobs that require both SQL and Python
SELECT 
    j.job_title,
    c.company_name
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
WHERE s.skill_name IN ('SQL', 'Python')
GROUP BY j.job_id, j.job_title, c.company_name
HAVING COUNT(DISTINCT s.skill_name) = 2;

-- 8. Skill count per job
SELECT 
    j.job_title,
    c.company_name,
    COUNT(s.skill_id) AS total_skills_required
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
GROUP BY j.job_title, c.company_name
ORDER BY total_skills_required DESC;

-- 9. Create function to categorize salary
CREATE OR REPLACE FUNCTION salary_level(salary NUMERIC)
RETURNS TEXT AS $$
BEGIN
    IF salary >= 130000 THEN
        RETURN 'High';
    ELSIF salary >= 90000 THEN
        RETURN 'Medium';
    ELSE
        RETURN 'Low';
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Use function
SELECT 
    job_title,
    salary_year_avg,
    salary_level(salary_year_avg) AS salary_level
FROM jobs;

-- 10. Final business insight query
SELECT 
    j.job_title,
    c.company_name,
    j.work_mode,
    j.salary_year_avg,
    COUNT(s.skill_id) AS total_skills
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
JOIN job_skills js
ON j.job_id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id
GROUP BY j.job_title, c.company_name, j.work_mode, j.salary_year_avg
ORDER BY j.salary_year_avg DESC;