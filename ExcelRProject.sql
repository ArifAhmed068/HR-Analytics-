create database hr;

use hr;

create table HR_1 
(
Age	 int (20),
Attrition varchar(10),
BusinessTravel varchar(100),
DailyRate int (50),
Department varchar(100),
	DistanceFromHome int(10),
	Education int(10),
	EducationField varchar(100),
	EmployeeCount int(10),
	EmployeeNumber int(100) PRIMARY KEY,
	EnvironmentSatisfaction int(10),
	Gender	varchar(50),
    HourlyRate int(50),
	JobInvolvement int(10),
	JobLevel	int(10),
    JobRole	varchar(100),
    JobSatisfaction int(10),
	MaritalStatus varchar(50)
);


create table HR_2
(
`Employee ID`	int(100) PRIMARY KEY,
MonthlyIncome int(100) ,
MonthlyRate	int(100) ,
NumCompaniesWorked int(50) ,
	Over18 varchar(50),
	OverTime varchar(50),
	PercentSalaryHike float(3,1) ,
	PerformanceRating	int(10) ,
    RelationshipSatisfaction	int(10) ,
    StandardHours int(10) ,
	StockOptionLevel int(10) ,
	TotalWorkingYears	int(50) ,
    TrainingTimesLastYear int(50) ,
	WorkLifeBalance int(50) ,
	YearsAtCompany	int(50) ,
    YearsInCurrentRole int(50) ,
	YearsSinceLastPromotion	 int(50) ,
    YearsWithCurrManager int(50) 
    );
    
            SET GLOBAL local_infile = 1;

    
LOAD DATA LOCAL INFILE 'C:/Lenovo C Drive/C Drive/ExcelR_Course/Project - HR ANALYSTS/SQL Project Answers/HR_2.csv' INTO TABLE HR_2
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



select * from HR_1;

select * from HR_2;



-- Average Attrition Rate for All Departments


SELECT department,
    sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    (sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / sum(employeecount))*100 AS Attrition_Rate
FROM HR_1
group by department;



-- Average Hourly Rate of Male Research Scientist

select jobrole, gender, avg(hourlyrate)
from HR_1
where gender = 'Male' and jobrole = 'Research Scientist'
group by jobrole, gender;


-- Attrition Rate vs Monthly Income Stats


select round(avg(monthlyincome),2) as Average_Monthly_Income, attrition
from  
(select attrition, monthlyincome
from hr_1 inner join hr_2
on hr_1.employeenumber = hr_2.`employee id`) as t
 group by attrition;
 
 
 -- Average total working years per department
 
 
 select round(avg(totalworkingyears),2) , department 
 from
(select Department, totalworkingyears
from hr_1 inner join hr_2
on hr_1.employeenumber = hr_2.`employee id`) as t
 group by department;
 
 
 -- Calculate the average (or distribution) of WorkLifeBalance (1 to 4 scale) for Job Role
 
 
 
 select round(avg(WorkLifeBalance),2) , jobrole
 from
 (select jobrole, WorkLifeBalance
from hr_1 inner join hr_2
on hr_1.employeenumber = hr_2.`employee id`) as t
 group by jobrole;
 


--  Attrition Rate vs Years Since Last Promotion


select yearssincelastpromotion from hr_2;



select attrition, 

case
   when yearssincelastpromotion<=10 then "0-10"
   when yearssincelastpromotion<=20 then "10-20"
   when yearssincelastpromotion<=30 then "20-30"
   when yearssincelastpromotion<=40 then "30-40"
   else "40+"
   end as YearGroup, count(attrition)
   
   from
   
(select attrition, yearssincelastpromotion
from hr_1 inner join hr_2
on hr_1.employeenumber = hr_2.`employee id`) as t
 
where attrition = 'Yes'
group by YearGroup , attrition;



