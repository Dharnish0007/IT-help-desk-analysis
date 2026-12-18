# IT-help-desk-analysis
IT helpdesk ticket analytics for ITPro Services: MySQL database, Python (Pandas) data cleaning and analysis in Jupyter, and a Power BI dashboard covering SLA breaches, resolution times and agent performance.
End-to-end analysis of IT support tickets for ITPro Services (a fictional company): SLA performance, resolution times and agent workload, built with MySQL, Python (Pandas) and Power BI.

Objective

Understand how the helpdesk is performing and where it is falling short:

How often are SLAs breached, and for which priorities?
Which issue categories take the longest to resolve?
How are tickets distributed across agents, and how do agents perform?
How large is the open-ticket backlog?
Tech Stack
Tool	Purpose
MySQL	Relational database (itpro) with primary and foreign keys
Python (Pandas, SQLAlchemy, Matplotlib)	Data cleaning and analysis in Jupyter Notebook
Power BI	Interactive 3-page dashboard with DAX measures
Dataset

300 support tickets across 4 tables:

Table	Description
tickets	Ticket ID, employee, agent, category, priority, status, created/resolved dates, resolution hours, SLA status
agents	Agent ID, department, designation, date joined
employees	Employee ID, name, department, location
categories	Category ID, name, SLA target hours
Data Cleaning
Converted date columns and resolution time to proper data types
Fixed one date stored in a different format (day-month-year)
Confirmed that the 112 blank resolved dates are unresolved tickets (Open / In Progress), matching the "Pending" SLA status
Checked for duplicates and nulls (none found)
Key Findings
300 tickets: 188 closed, 112 open (60 Open, 52 In Progress)
Overall SLA breach rate: 23.9% of closed tickets
Critical tickets breach SLA the most (35.3%), compared with about 22-24% for High, Medium and Low
Hardware Issues take the longest to resolve (about 20.3 hours on average); Password Resets take about 1 hour
Closed-ticket workload is uneven across the 10 agents, from 9 to 24 tickets per agent
Dashboard

Three report pages:

Overview: total, open and closed tickets, SLA breach %, average resolution time, tickets by status, priority and category, monthly trend
Agent Performance: tickets closed, resolution time and SLA breach rate by agent and department
Category & Trends: category, priority and location breakdowns over time

Dashboard

Repository Structure
├── helpdesk_analysis.ipynb      # Python cleaning and analysis
├── tickets_cleaned.csv          # Cleaned ticket data
├── agent_performance.csv        # Agent-level summary
├── ITHelpdesk_Dashboard.pbix    # Power BI dashboard
├── screenshots/                 # Dashboard images
└── README.md
How to Run
Create the itpro database in MySQL and load the four tables.
Install the packages: pip install jupyter pandas sqlalchemy pymysql matplotlib
Update the connection string in the notebook with your MySQL password.
Run python -m notebook and open helpdesk_analysis.ipynb.
Open ITHelpdesk_Dashboard.pbix in Power BI Desktop.
Author
<img width="1378" height="746" alt="image" src="https://github.com/user-attachments/assets/71e597c8-6c14-4055-88b5-e7818aa7f121" />


Dharnish K LinkedIn | GitHub | dharanishtkd@gmail.com
