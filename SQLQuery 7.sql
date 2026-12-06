select * from [HR-Employee-Attrition]
--1 Count of Employees department wise
select * from [HR-Employee-Attrition]
select  count([EmployeeNumber]) as Number_of_employess,[Department]
from [HR-Employee-Attrition]
where [Attrition] = 'NO'
group by [Department]
order by Number_of_employess asc
--2 what % of attrition
select * from [HR-Employee-Attrition]
SELECT COUNT(*)AS Total_Employees,SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)   AS Employees_Left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM [HR-Employee-Attrition];
/* --3 over time analysis: how many do overtime,
how many left who were doing overtime,
% of emp who left were doing overtime: left +overtime/total_emp_overtime */ 
select * from [HR-Employee-Attrition]
select count(*) as total_emp_overtime
from [HR-Employee-Attrition]
where [OverTime] = 'yes'
select count(*) as total_emp_overtime
from [HR-Employee-Attrition]
where [OverTime] = 'yes' and [Attrition] = 'yes'
SELECT COUNT(CASE WHEN Attrition = 'Yes' THEN 1  END) * 100 / COUNT(*) AS Left_Of_Overtime
FROM [HR-Employee-Attrition]
WHERE OverTime = 'Yes';	
/*--4 Employess with highest performance 
& high performing emp who left organizaton & 
% of left high performing emp: left +high per/ total_high_performing*/
select * from [HR-Employee-Attrition]
select count(*) as Total_High_performing
from [HR-Employee-Attrition]
where [PerformanceRating] = 4
SELECT COUNT(*) AS Left_High_Performing
FROM [HR-Employee-Attrition]
WHERE PerformanceRating = 4 AND Attrition = 'Yes';
SELECT  COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100 / COUNT(*) Left_High_Performing
FROM [HR-Employee-Attrition]
WHERE PerformanceRating = 4;
--5 Analysis num of companies worked,need overall avg, current emp avg and left emp avg using bucket
SELECT AVG(cast(NumCompaniesWorked as decimal))AS Overall_Avg,
AVG(CASE WHEN Attrition = 'No'  THEN cast(NumCompaniesWorked as decimal) END)  AS Current_Emp_Avg,
AVG(CASE WHEN Attrition = 'Yes' THEN cast(NumCompaniesWorked as decimal) END)  AS Left_Emp_Avg
FROM [HR-Employee-Attrition];
/*--6 company work bucket    atrrition    totalemp   attrition rate
        0-3
        3-6
        6+*/
SELECT	CASE WHEN NumCompaniesWorked < 3 THEN '0-3'
		WHEN NumCompaniesWorked < 6 THEN '3-6'
		ELSE '6+'
		END AS Company_Bucket,
		SUM(CASE WHEN Attrition = 'Yes' THEN 1 END) AS Attrition,
		COUNT(*) AS Total_Emp,
		SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 END) * 100/ COUNT(*) AS Attrition_Rate
FROM	[HR-Employee-Attrition]
GROUP BY
		CASE WHEN NumCompaniesWorked < 3 THEN '0-3' WHEN NumCompaniesWorked < 6 THEN '3-6'ELSE '6+' END
ORDER BY Company_Bucket
/*--7ATTRITION TOTAL EMP  AVG.PER SALARYHIKE AVG.MONTHLYINCOME
YES 
NO*/
 SELECT Attrition,COUNT(*) AS Total_Emp,
AVG(CAST(PercentSalaryHike AS DECIMAL)) AS Avg_Percent_Salary_Hike,
AVG(CAST(MonthlyIncome AS DECIMAL)) AS Avg_Monthly_Income
FROM [HR-Employee-Attrition]
GROUP BY Attrition
ORDER BY Attrition DESC;














