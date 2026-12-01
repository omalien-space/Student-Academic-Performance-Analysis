-- ============================================================
-- BCA FINAL-YEAR PROJECT
-- Student Academic Performance Analysis
-- Database: SQLite
-- Analysis table: Students_Analysis
-- Expected records: 750
-- ============================================================

-- QUERY 01: Total number of students
SELECT COUNT(*) AS Total_Students
FROM Students_Analysis;


-- QUERY 02: List all departments
SELECT DISTINCT Department
FROM Students_Analysis
ORDER BY Department;


-- QUERY 03: Number of students in each department
SELECT
    Department,
    COUNT(*) AS Total_Students
FROM Students_Analysis
GROUP BY Department
ORDER BY Department;


-- QUERY 04: Overall average final exam marks
SELECT
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Final_Marks
FROM Students_Analysis;


-- QUERY 05: Department-wise average final exam marks
SELECT
    Department,
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Marks
FROM Students_Analysis
GROUP BY Department
ORDER BY Average_Marks DESC;


-- QUERY 06: Pass and fail student count
SELECT
    Result,
    COUNT(*) AS Total_Students
FROM Students_Analysis
GROUP BY Result
ORDER BY Result;


-- QUERY 07: Overall pass percentage
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Result = 'Pass' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Pass_Percentage
FROM Students_Analysis;


-- QUERY 08: Student count by performance category
SELECT
    Performance_Category,
    COUNT(*) AS Total_Students
FROM Students_Analysis
GROUP BY Performance_Category
ORDER BY Total_Students DESC;


-- QUERY 09: Gender distribution
SELECT
    Gender,
    COUNT(*) AS Total_Students
FROM Students_Analysis
GROUP BY Gender
ORDER BY Gender;


-- QUERY 10: Semester-wise average final marks
SELECT
    Semester,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Marks
FROM Students_Analysis
GROUP BY Semester
ORDER BY Semester;


-- QUERY 11: Overall average attendance percentage
SELECT
    ROUND(AVG(Attendance_Percentage), 2) AS Average_Attendance
FROM Students_Analysis;


-- QUERY 12: Study hours group compared with average final marks
SELECT
    CASE
        WHEN Study_Hours_Per_Day < 2 THEN 'Below 2 Hours'
        WHEN Study_Hours_Per_Day < 4 THEN '2 to 4 Hours'
        WHEN Study_Hours_Per_Day < 6 THEN '4 to 6 Hours'
        ELSE '6 Hours or More'
    END AS Study_Hours_Group,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Marks
FROM Students_Analysis
GROUP BY Study_Hours_Group
ORDER BY MIN(Study_Hours_Per_Day);


-- QUERY 13: Top 10 students by final exam marks
SELECT
    Student_ID,
    Student_Name,
    Department,
    Final_Exam_Marks
FROM Students_Analysis
ORDER BY Final_Exam_Marks DESC
LIMIT 10;


-- QUERY 14: Bottom 10 students by final exam marks
SELECT
    Student_ID,
    Student_Name,
    Department,
    Final_Exam_Marks
FROM Students_Analysis
ORDER BY Final_Exam_Marks ASC
LIMIT 10;


-- QUERY 15: Department-wise pass percentage
SELECT
    Department,
    COUNT(*) AS Total_Students,
    SUM(CASE WHEN Result = 'Pass' THEN 1 ELSE 0 END) AS Passed,
    ROUND(
        100.0 * SUM(CASE WHEN Result = 'Pass' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Pass_Percentage
FROM Students_Analysis
GROUP BY Department
ORDER BY Pass_Percentage DESC;


-- QUERY 16: Count students with attendance below 75 percent
SELECT
    COUNT(*) AS Low_Attendance_Students
FROM Students_Analysis
WHERE Attendance_Percentage < 75;


-- QUERY 17: Extracurricular participation and average final marks
SELECT
    Extracurricular,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Marks
FROM Students_Analysis
GROUP BY Extracurricular
ORDER BY Extracurricular;


-- QUERY 18: Internet access and average final marks
SELECT
    Internet_Access,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Final_Exam_Marks), 2) AS Average_Marks
FROM Students_Analysis
GROUP BY Internet_Access
ORDER BY Internet_Access;


-- OPTIONAL: Display individual students with attendance below 75 percent
-- Run this separately if you want to view the student records.
-- SELECT
--     Student_ID,
--     Student_Name,
--     Department,
--     Attendance_Percentage,
--     Result
-- FROM Students_Analysis
-- WHERE Attendance_Percentage < 75
-- ORDER BY Attendance_Percentage ASC;

-- END OF SQL ANALYSIS SCRIPT
