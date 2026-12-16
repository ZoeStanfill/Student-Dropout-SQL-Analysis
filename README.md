
DROPOUT RISK 2026 ANALYSIS 
In this analysis I hope to find out how factors like attendance, study habits, performance, etc. might affect student dropout in college.


PROJECT OVERVIEW
My project investigates which factors are associated with student dropout. Student dropout rates are important to investigate because they can act as an early warning signal for individual life chances, school quality, and broader economic and public health costs. I will be using SQL to answer the following questions
1. What percentage of students drop out?
2. Which course has the highest dropout rate?
3. Is the dropout rate different between online, part-time and full-time students?
4. Do students who work part time have a different dropout rate?
5. Is there an association between attendance and dropout?
6. What is the average number of missed deadlines for students who stayed versus those who dropped out?
7. What are the average GPAs for students with low, medium, and high family incomes?
8. Which 10 students have the highest number of failed units?


DATASET INFORMATION
My dataset is named Student Dropout Risk created by Mohan Krishna. It has 100,000 rows and 34 columns. Calibrated using data from the National Center for Education Statistics (NCES) 2023, UNESCO Global Education Monitoring Report 2023, OECD Education at a Glance 2023, Georgetown Center on Education and the Workforce, American College Health Association NCHA 2023, ACT National Dropout Prevention Center, and Tinto's Student Integration Model. All records are fully synthetic - no real student data is present. 
Here is the link to the kaggle website  https://www.kaggle.com/datasets/mohankrishnathalla/student-academic-performance-and-dropout-risk/data

LIMITATIONS
The dataset is synthetic and does not contain actual student records.
The analysis identifies associations between variables but cannot establish causation.
The results represent patterns within this particular dataset and may not represent all college students.

TOOLS I USED 
I used SQL to query, aggregate and filter the data. I used SQLite for database management. I used DBeaver as my SQL development environment and GitHub for my project storage and documentation.

I used the following SQL techniques 

SQL technique  How I used it
SELECT         Retrieving data
WHERE          Filtering records
GROUP BY       Comparing student categories
ORDER BY       Sorting results
JOIN           Combining tables
AVG()          Calculating averages
COUNT()        Counting students
ROUND()        Formatting results
CASE WHEN      Categorizing attendance
SUM()          Calculating totals




KEY FINDINGS AND RESULTS

1. What percentage of students drop out?
32% of the students in my dataset dropped out of school.


2. Which course has the highest dropout rate?
STEM had the highest dropout percentage with 32.15% followed closely by Health Sciences with 32.11%, and Arts and Humanities with 32.1%.


3. Is the dropout rate different between online, part-time and full-time students? The highest percentage of students dropping out are part-time students with 33.67% followed by full-time students with 32% and lastly online students with 29.21% dropping out.


4. Do students who work part time have a different dropout rate?
A higher percentage of students with a part time job dropped out (39.83%) than those without (24.72%).


5. Is there an association between attendance and dropout?
We can see in the dataset that the higher the attendance then the lower the chances of dropout are.
Attendance category  	Dropout percentage
Low Attendance		%59.30
Below Average		%42.35
Average			%29.41
High Attendance		%17.85


6. What is the average number of missed deadlines for students who stayed versus those who dropped out?
The average amount of missed deadlines for those who didn't drop out was 1.87 while the average for those who did was 3.44.


7. What are the average GPAs for students with low, medium, and high family incomes?
We can see a small increase in GPA with family income
Average GPA  	Family income level
2.13			Low
2.29			Middle
2.44			High




8. Which 10 students have the highest number of failed units?
 Here we can see the IDs of the students with the most units failed. 48102 failed 17 units which is the most out of anyone
ID #		Units failed
48102		17
12127		16
39602		16
37958		15
47360		15
73543		15
75303		15
96373		15
4367		14
14776		14


CONCLUSION
Through this project, I was able to use SQL to investigate several factors associated with student dropout rates. Some of the most interesting findings were the relationship between attendance and dropout, the difference in dropout rates between students with and without part-time jobs, and the higher average number of missed deadlines among students who dropped out.
The results suggest that academic engagement and student circumstances are associated with dropout rates. This project also helped me develop my SQL skills by using techniques such as JOINs, aggregate functions, GROUP BY, ORDER BY, and CASE WHEN statements to organize and analyze a large dataset.
Overall, this project gave me a better understanding of how SQL can be used to investigate real-world questions and identify patterns in data.

