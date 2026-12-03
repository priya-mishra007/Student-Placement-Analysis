-- =====================================================
-- STUDENT PLACEMENT DATA ANALYSIS
-- =====================================================

-- Select Database
USE student_placement_analysis;


-- =====================================================
-- 1. VIEW SAMPLE DATA
-- =====================================================

SELECT *
FROM students
LIMIT 10;


-- =====================================================
-- 2. TOTAL NUMBER OF STUDENTS
-- =====================================================

SELECT 
    COUNT(*) AS total_students
FROM students;


-- =====================================================
-- 3. PLACED AND NOT PLACED STUDENTS
-- =====================================================

SELECT 
    placed,
    COUNT(*) AS total_students
FROM students
GROUP BY placed;


-- =====================================================
-- 4. OVERALL PLACEMENT SUMMARY
-- =====================================================

SELECT 
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    COUNT(*) - SUM(placed) AS not_placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students;


-- =====================================================
-- 5. DOMAIN-WISE PLACEMENT ANALYSIS
-- =====================================================

SELECT 
    preferred_domain,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY preferred_domain
ORDER BY placement_rate DESC;


-- =====================================================
-- 6. GENDER-WISE PLACEMENT ANALYSIS
-- =====================================================

SELECT 
    gender,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY gender
ORDER BY placement_rate DESC;


-- =====================================================
-- 7. AVERAGE CGPA OF PLACED VS NOT PLACED STUDENTS
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(cgpa), 2) AS average_cgpa
FROM students
GROUP BY placed;


-- =====================================================
-- 8. CGPA RANGE-WISE PLACEMENT ANALYSIS
-- =====================================================

SELECT 
    cgpa_range,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY cgpa_range
ORDER BY cgpa_range;


-- =====================================================
-- 9. INTERNSHIP ANALYSIS
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(internships_count), 2) AS avg_internships,
    ROUND(AVG(internship_months), 2) AS avg_internship_months
FROM students
GROUP BY placed;


-- =====================================================
-- 10. AVERAGE SKILL SCORES
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(coding_score), 2) AS avg_coding_score,
    ROUND(AVG(aptitude_score), 2) AS avg_aptitude_score,
    ROUND(AVG(communication_score), 2) AS avg_communication_score,
    ROUND(AVG(technical_score), 2) AS avg_technical_score
FROM students
GROUP BY placed;


-- =====================================================
-- 11. RESUME AND INTERVIEW PERFORMANCE
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(resume_score), 2) AS avg_resume_score,
    ROUND(AVG(mock_interview_score), 2) AS avg_mock_interview_score,
    ROUND(AVG(soft_skills_score), 2) AS avg_soft_skills_score
FROM students
GROUP BY placed;


-- =====================================================
-- 12. PROJECT AND CERTIFICATION ANALYSIS
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(projects_count), 2) AS avg_projects,
    ROUND(AVG(major_projects), 2) AS avg_major_projects,
    ROUND(AVG(certifications_count), 2) AS avg_certifications,
    ROUND(AVG(github_projects), 2) AS avg_github_projects
FROM students
GROUP BY placed;


-- =====================================================
-- 13. HACKATHON ANALYSIS
-- =====================================================

SELECT 
    placed,
    ROUND(AVG(hackathons_participated), 2) AS avg_hackathons_participated,
    ROUND(AVG(hackathons_won), 2) AS avg_hackathons_won
FROM students
GROUP BY placed;


-- =====================================================
-- 14. BACKLOG-WISE PLACEMENT ANALYSIS
-- =====================================================

SELECT 
    backlogs,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY backlogs
ORDER BY backlogs;


-- =====================================================
-- 15. TOP 10 PLACED STUDENTS BY TECHNICAL SCORE
-- =====================================================

SELECT 
    student_id,
    cgpa,
    coding_score,
    technical_score,
    aptitude_score,
    preferred_domain
FROM students
WHERE placed = 1
ORDER BY technical_score DESC
LIMIT 10;


-- =====================================================
-- 16. TOP 10 PLACED STUDENTS BY CODING SCORE
-- =====================================================

SELECT 
    student_id,
    cgpa,
    coding_score,
    technical_score,
    github_projects,
    preferred_domain
FROM students
WHERE placed = 1
ORDER BY coding_score DESC
LIMIT 10;


-- =====================================================
-- 17. DOMAIN-WISE AVERAGE CGPA AND SKILL SCORES
-- =====================================================

SELECT 
    preferred_domain,
    ROUND(AVG(cgpa), 2) AS avg_cgpa,
    ROUND(AVG(coding_score), 2) AS avg_coding_score,
    ROUND(AVG(technical_score), 2) AS avg_technical_score,
    ROUND(AVG(aptitude_score), 2) AS avg_aptitude_score
FROM students
GROUP BY preferred_domain
ORDER BY preferred_domain;


-- =====================================================
-- 18. STUDENTS WITH HIGH CGPA AND PLACEMENT STATUS
-- =====================================================

SELECT 
    COUNT(*) AS students_with_cgpa_8_or_above,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
WHERE cgpa >= 8;


-- =====================================================
-- 19. PLACEMENT RATE OF STUDENTS WITH INTERNSHIPS
-- =====================================================

SELECT
    CASE
        WHEN internships_count > 0 THEN 'With Internship'
        ELSE 'Without Internship'
    END AS internship_status,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY internship_status;


-- =====================================================
-- 20. PLACEMENT RATE BY PROJECT EXPERIENCE
-- =====================================================

SELECT
    CASE
        WHEN projects_count = 0 THEN 'No Projects'
        WHEN projects_count BETWEEN 1 AND 2 THEN '1-2 Projects'
        WHEN projects_count BETWEEN 3 AND 4 THEN '3-4 Projects'
        ELSE '5+ Projects'
    END AS project_category,
    COUNT(*) AS total_students,
    SUM(placed) AS placed_students,
    ROUND(SUM(placed) * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY project_category
ORDER BY placement_rate DESC;