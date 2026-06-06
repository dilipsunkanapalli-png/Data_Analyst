select *
from beddetails

select *
from department

select *
from [Hospital detail]

Select *
from staff


--Operational Efficiency: 

--1Q:Average treatment cost by department:

Select d.Department_Name,AVG(h.treatemencost) as avg_treatmentcost
from [Hospital detail] h
left join department d
    on h.Dpt_ID = d.Dpt_ID
group by Department_Name
order by avg_treatmentcost desc

--2Q:Find departments with average ER time > 40 minutes

Select d.Department_Name,AVG(h.ER_Time) as Avg_ER_Time
from [Hospital detail] h
left join department d
    on h.Dpt_ID = d.Dpt_ID
group by Department_Name
Having AVG(h.ER_Time)>40
order by Avg_ER_Time asc

--3Q:Rank departments by total treatment cost

Select d.Department_Name,sum(h.treatemencost) as Total_Treatmentcost,
RANK() over(order by sum(h.treatemencost)desc) as Dept_Rank
from [Hospital detail] h
left join department d
    on h.Dpt_ID = d.Dpt_ID
group by d.Department_Name

--4Q:Find top 3 departments by patient count

Select Top 3
d.Department_Name,COUNT(*) AS Patient_Count
from [Hospital detail] h
left join department d
    on h.Dpt_ID = d.Dpt_ID
GROUP BY d.Department_Name
ORDER BY Patient_Count DESC

--5Q:Running total of treatment cost by date

select h.Date,
SUM(h.treatemencost) as Daily_total_treatmentcost,
SUM(sum(h.treatemencost)) over(order by h.date) as Running_Total
from [Hospital detail] h
Group by h.Date

--6Q:Find patients whose ER time is above overall average

;WITH OAG as
(SELECT AVG(ER_Time) AS OverallAvg
FROM [Hospital detail])

SELECT h.Name,ER_Time
FROM [Hospital detail] h, OAG
WHERE h.ER_Time>oag.OverallAvg

--7Q:Find patients who visited the hospital more than once 

select Name,count(*) as Visit_Count
from [Hospital detail] h
group by h.Name
having count(*) >1


