SELECT * FROM student_dropout_risk sdr 

/***Some questions I want to answer in this analysis.
dropout questions
1. What percentage of students drop out?
2. Which course has the highest dropout rate?
3. Is the dropout rate different between online and full-time students?
4. Do students who work part time have a different dropout rate?
5. Is there an association between attendance and dropout?
6. What is the average number of missed deadlines for students who stayed versus those who dropped out?
7. What are the average GPAs for students with low, medium, and high family incomes?
8. Which 10 students have the highest number of failed units?***/


--here I split the table into two tables so I can use the JOIN function.
CREATE TABLE student_information AS
SELECT
    person_id,
    age,
    gender,
    nationality,
    course_type,
    study_mode
FROM student_dropout_risk;


CREATE TABLE student_performance AS
SELECT
    person_id,
    gpa_semester_1,
    gpa_semester_2,
    attendance_rate,
    units_passed,
    units_failed,
    dropout
FROM student_dropout_risk;




--Q1. what percentage of students dropped out?

SELECT ROUND(AVG(dropout) * 100, 2) AS dropout_percentage
FROM student_dropout_risk sdr 
--from this query we can see that 32% of the people in our dataset dropped out.


--Q2. which course had the highest rate of dropout?

SELECT si.course_type, 
COUNT(*) as total_students, 
ROUND(100.0 * SUM(sp.dropout)/COUNT(*), 2) as percent_dropout
FROM student_performance sp
JOIN student_information si ON sp.person_id = si.person_id
GROUP BY si.course_type 
ORDER BY percent_dropout DESC;
--from this query we can see that STEM had the highest dropout rate with 32.15% 
--followed by Health Sciences with 32.11%, and Arts and Humanities with 32.1%


--Q3. is drppout rate different betweent online, part-time and full-time students?

SELECT ROUND(AVG(dropout)*100,2) AS percentage_of_dropout, sdr.study_mode 
FROM student_dropout_risk sdr 
GROUP BY study_mode
ORDER BY percentage_of_dropout DESC;
--from this query we can see that the highest percentage of students dropping out
--are part-time students with 33.67% followed by full-time students with 32% and 
--lastly online students with 29.21% dropping out.


--Q4. do students who work part time have different dropout rate?


SELECT ROUND(AVG(dropout)*100,2) AS percentage_of_dropout, sdr.part_time_job  
FROM student_dropout_risk sdr 
GROUP BY part_time_job 
ORDER BY percentage_of_dropout DESC;
--from this query we can see that 39.83% students with part-time jobs in our 
--dataset dropped out, compared to 24.74% of students who dropped out and 
--don't have a part-time job.


--Q5. is there an association between attendance and dropout?


WITH attendance_groups AS (
    SELECT
        CASE
            WHEN attendance_rate < 50 THEN 'Low Attendance'
            WHEN attendance_rate < 70 THEN 'Below Average'
            WHEN attendance_rate < 85 THEN 'Average'
            ELSE 'High Attendance'
        END AS attendance_category,
        dropout
    FROM student_dropout_risk
)
SELECT
    attendance_category,
    COUNT(*) AS total_students,
    ROUND(AVG(dropout) * 100, 2) AS dropout_percentage
FROM attendance_groups
GROUP BY attendance_category
ORDER BY dropout_percentage DESC;

--in this query we can see that the higher the attendance then the lower the chances of dropout are. 


--Q6. what is the average number of missed dealines for students who stayed versus those who dropped out?
SELECT
    ROUND(AVG(missed_deadlines), 2) AS average_missed_deadlines,
    dropout
FROM student_dropout_risk sdr
GROUP BY dropout;
--from this query we can see that the average amount of missed deadlines for those who didn't drop out
--was 1.87 while the average for those who did was 3.44.


--Q7. what are the average gpas for students with low, medium, amd high family incomes?

SELECT ROUND(AVG((sdr.gpa_semester_1 + sdr.gpa_semester_2)/2),2) AS overall_gpa, sdr.family_income_level 
FROM student_dropout_risk sdr 
GROUP BY family_income_level 
ORDER BY overall_gpa 
--We can see a small increase in GPA with family income


--Q8. which 10 students have the highest number of units failed?
SELECT sdr.person_id, sdr.units_failed 
FROM student_dropout_risk sdr 
ORDER BY sdr.units_failed DESC
LIMIT 10

--Here you can see the IDs of the students with the most units failed. 
--48102 failed 17 units which is the most out of anyone.








