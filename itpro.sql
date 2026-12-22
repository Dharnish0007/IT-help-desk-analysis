CREATE DATABASE itpro;
select * from itpro.employees;
select * from itpro.tickets;
select * from itpro.agents;
select * from itpro.categories;

#Total tickets raised
select count(*) from itpro.tickets;

#Ticket count by Priority
select priority,count(*)as count_tickets from itpro.tickets
group by priority;

#Count by Status
select Status,count(*) as count_sta from itpro.tickets
group by Status;

#List Critical tickets
select * from itpro.tickets
where Priority='Critical';

#list Critical which all are closed
select * from itpro.tickets
where Priority='Critical' and Status ='In Progress';

#Average resolution time (closed only)
select avg(ResolutionTimeHours) as avg_resol_time from itpro.tickets
where Status = 'Closed';

#Ticket + employee name
select t.TicketId,e.EmployeeName,t.Priority,t.Status from itpro.tickets as t
join itpro.employees as e
on t.EmployeeId = e.EmployeeId;

#Ticket + agent name
select t.TicketId,a.AgentId,t.Priority,t.Status from itpro.tickets as t
join itpro.agents as a
on t.AgentId = a.AgentId;

#Ticket count by category name
select c.CategoryName,count(TicketId) as count_tic from itpro.tickets as t
join itpro.categories as c
on c.CategoryId = t.CategoryId
group by c.CategoryName
order by count_tic desc;

#Department with most tickets
select e.Department,count(TicketId) as count_tic from itpro.tickets as t
join itpro.employees as e
on e.EmployeeId=t.EmployeeId
group by e.Department
order by count_tic desc
limit 1;

#Tickets per agent with name
select a.AgentName,count(TicketId) as count_tic from itpro.agents as a
join itpro.tickets as t
on t.AgentId=a.AgentId
group by a.AgentName
order by count_tic desc;

#SLA breached tickets with employee + category
select t.TicketId,e.EmployeeId,c.CategoryName,t.Priority from itpro.tickets as t
join itpro.employees as e 
on t.EmployeeId=e.EmployeeId
join itpro.categories as c
on c.CategoryId=t.CategoryId
where SLABreached ='Yes';









