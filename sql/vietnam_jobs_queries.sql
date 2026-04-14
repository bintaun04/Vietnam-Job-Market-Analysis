-- 1. Tổng quan số lượng tin tuyển dụng
SELECT COUNT(*) AS total_jobs,
       COUNT(DISTINCT company) AS total_companies
FROM jobs;

-- 2. Top 10 ngành nghề tuyển nhiều nhất
SELECT industry, COUNT(*) AS job_count
FROM jobs
GROUP BY industry
ORDER BY job_count DESC
LIMIT 10;

-- 3. Mức lương trung bình theo ngành (chỉ lấy tin có lương)
SELECT industry,
       ROUND(AVG(salary_min), 0) AS avg_salary_min,
       ROUND(AVG(salary_max), 0) AS avg_salary_max,
       COUNT(*) AS job_count
FROM jobs
WHERE salary_min IS NOT NULL
GROUP BY industry
ORDER BY avg_salary_max DESC
LIMIT 10;

-- 4. Phân bố theo khu vực (thành phố)
SELECT location, COUNT(*) AS job_count
FROM jobs
GROUP BY location
ORDER BY job_count DESC
LIMIT 15;

-- 5. Lương theo mức vị trí (position_level)
SELECT position_level,
       ROUND(AVG(salary_min), 0) AS avg_salary_min,
       ROUND(AVG(salary_max), 0) AS avg_salary_max
FROM jobs
WHERE salary_min IS NOT NULL
GROUP BY position_level
ORDER BY avg_salary_max DESC;