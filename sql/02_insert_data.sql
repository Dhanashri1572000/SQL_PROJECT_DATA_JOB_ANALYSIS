INSERT INTO companies (company_name, industry, company_location)
VALUES
('Google', 'Technology', 'California'),
('Amazon', 'E-commerce', 'Washington'),
('Netflix', 'Entertainment', 'California'),
('JPMorgan Chase', 'Finance', 'New York'),
('Airbnb', 'Travel', 'California'),
('Walmart', 'Retail', 'Arkansas'),
('Tesla', 'Automotive', 'Texas');

INSERT INTO jobs (job_title, company_id, job_location, job_type, work_mode, salary_year_avg, job_posted_date)
VALUES
('Data Analyst', 1, 'California', 'Full-time', 'Hybrid', 95000, '2025-01-10'),
('Data Scientist', 2, 'Washington', 'Full-time', 'Remote', 135000, '2025-01-15'),
('Business Analyst', 4, 'New York', 'Full-time', 'Onsite', 85000, '2025-02-01'),
('Data Engineer', 3, 'California', 'Full-time', 'Remote', 145000, '2025-02-20'),
('Machine Learning Engineer', 1, 'California', 'Full-time', 'Hybrid', 165000, '2025-03-05'),
('BI Analyst', 6, 'Arkansas', 'Full-time', 'Onsite', 78000, '2025-03-15'),
('Product Data Analyst', 5, 'California', 'Contract', 'Remote', 105000, '2025-04-01'),
('Analytics Engineer', 7, 'Texas', 'Full-time', 'Hybrid', 125000, '2025-04-12'),
('SQL Developer', 4, 'New York', 'Full-time', 'Remote', 99000, '2025-04-25'),
('Data Analyst', 6, 'Texas', 'Part-time', 'Remote', 72000, '2025-05-05');

INSERT INTO skills (skill_name)
VALUES
('SQL'),
('Python'),
('Excel'),
('Tableau'),
('Power BI'),
('PostgreSQL'),
('AWS'),
('Machine Learning'),
('ETL'),
('Statistics');

INSERT INTO job_skills (job_id, skill_id)
VALUES
(1,1), (1,2), (1,3), (1,4),
(2,1), (2,2), (2,8), (2,10),
(3,1), (3,3), (3,5),
(4,1), (4,2), (4,6), (4,7), (4,9),
(5,1), (5,2), (5,8), (5,10),
(6,1), (6,3), (6,5),
(7,1), (7,2), (7,4),
(8,1), (8,2), (8,6), (8,9),
(9,1), (9,6),
(10,1), (10,3), (10,5);