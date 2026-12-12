-- name: kpis
SELECT COUNT(*) headcount, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) attrition_pct, ROUND(AVG(MonthlyIncome),0) avg_income, ROUND(AVG(YearsAtCompany),1) avg_tenure FROM emp;
-- name: by_dept
SELECT Department label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1 ORDER BY rate DESC;
-- name: by_role
SELECT JobRole label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1 ORDER BY rate DESC;
-- name: by_overtime
SELECT CASE WHEN OverTime='Yes' THEN 'Works overtime' ELSE 'No overtime' END label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1;
-- name: by_income
SELECT CASE WHEN MonthlyIncome<3000 THEN '1: <3K' WHEN MonthlyIncome<6000 THEN '2: 3-6K' WHEN MonthlyIncome<10000 THEN '3: 6-10K' ELSE '4: 10K+' END label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1 ORDER BY 1;
-- name: by_tenure
SELECT CASE WHEN YearsAtCompany<2 THEN '1: 0-1 yrs' WHEN YearsAtCompany<5 THEN '2: 2-4 yrs' WHEN YearsAtCompany<10 THEN '3: 5-9 yrs' ELSE '4: 10+ yrs' END label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1 ORDER BY 1;
-- name: by_age
SELECT CASE WHEN Age<30 THEN '1: Under 30' WHEN Age<40 THEN '2: 30-39' WHEN Age<50 THEN '3: 40-49' ELSE '4: 50+' END label, COUNT(*) n, ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) rate FROM emp GROUP BY 1 ORDER BY 1;
