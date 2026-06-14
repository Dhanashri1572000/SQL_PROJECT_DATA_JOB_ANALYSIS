DROP TABLE IF EXISTS job_skills;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS skills;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(100),
    company_location VARCHAR(100)
);

CREATE TABLE jobs (
    job_id SERIAL PRIMARY KEY,
    job_title VARCHAR(100) NOT NULL,
    company_id INT REFERENCES companies(company_id),
    job_location VARCHAR(100),
    job_type VARCHAR(50),
    work_mode VARCHAR(50),
    salary_year_avg NUMERIC(10,2),
    job_posted_date DATE
);

CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL
);

CREATE TABLE job_skills (
    job_id INT REFERENCES jobs(job_id),
    skill_id INT REFERENCES skills(skill_id),
    PRIMARY KEY (job_id, skill_id)
);