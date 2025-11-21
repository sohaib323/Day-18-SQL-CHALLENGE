Day 18 (23/11): UNION and UNION ALLDay 18 (23/11):


### Practice Questions:

1. Combine patient names and staff names into a single list.
2. Create a union of high satisfaction patients (>90) and low satisfaction patients (<50).
3. List all unique names from both patients and staff tables.


1 select name from patients
union all
select staff_name from staff;


2 select *from patients where satisfaction > 90
union 
select *from patients where satisfaction <50;

3 select name from patients
union 
select staff_name from staff;



### Daily Challenge:

**Question:** Create a comprehensive personnel and patient list showing:
identifier (patient_id or staff_id), full name, type ('Patient' or 'Staff'),
and associated service.
Include only those in 'surgery' or 'emergency' services. Order by type, then service, then name.




select patient_id as identifier,service,name as full_name from patients where service ='surgery' or service = 'emergency' 
union all
select staff_id,staff_name,service from staff where service ='surgery' or service = 'emergency' order by type,full_name ,service;

