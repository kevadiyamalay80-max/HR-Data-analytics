create database hdb;
use hdb;

select count(*) from `HR-Employee-Attrition`;

SELECT ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2)
AS AttritionRate
FROM `HR-Employee-Attrition`;

SELECT Department,
COUNT(*) Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) LeftEmployees
FROM `HR-Employee-Attrition`
GROUP BY Department;

select Gender,count(Attrition) from `HR-Employee-Attrition`
group by Gender;

select JobRole,count(Attrition) from `HR-Employee-Attrition`
group by JobRole;

select EducationField,count(Attrition) from `HR-Employee-Attrition`
group by EducationField;

select MaritalStatus,count(Attrition) from `HR-Employee-Attrition`
group by MaritalStatus;

select OverTime,count(Attrition) from MonthlyIncome
group by OverTime;

select avg(MonthlyIncome) from `HR-Employee-Attrition`;

select Department,sum(MonthlyIncome) from `HR-Employee-Attrition`
group by Department
limit 3;

select avg(TotalWorkingYears) from `HR-Employee-Attrition`;

select agegroup,count(Attrition) from `HR-Employee-Attrition`
group by agegroup;

select JobRole,sum(MonthlyIncome) from`HR-Employee-Attrition`
group by JobRole;

select * from `HR-Employee-Attrition` order by MonthlyIncome desc limit 10;

select * from `HR-Employee-Attrition`
where YearsAtCompany >10;

select WorkLifeBalance,count(Attrition)from `HR-Employee-Attrition`
group by WorkLifeBalance;

select DistanceFromHome ,count(Attrition)from `HR-Employee-Attrition`
group by DistanceFromHome;



