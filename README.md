# IT Helpdesk Ticket Analytics

End-to-end analysis of IT support tickets for ITPro Services (a fictional company): SLA performance, resolution times and agent workload, built with MySQL, Python and Power BI.

## Objective

- How often are SLAs breached, and for which priorities?
- Which issue categories take the longest to resolve?
- How are tickets distributed across agents, and how do agents perform?
- How large is the open-ticket backlog?

## Tech Stack

| Tool | Purpose |
|------|---------|
| Excel | Source data |
| MySQL | Relational database (`itpro`) with primary and foreign keys |
| Python (Pandas, Matplotlib) | Data cleaning and analysis in Jupyter |
| Power BI | Interactive 3-page dashboard with DAX measures |

## Dataset

300 support tickets across 4 tables:

| Table | Description |
|-------|-------------|
| tickets | Ticket ID, employee, agent, category, priority, status, created/resolved dates, resolution hours, SLA status |
| agents | Agent ID, department, designation, date joined |
| employees | Employee ID, name, department, location |
| categories | Category ID, name, SLA target hours |

## Data Cleaning

- Converted date columns and resolution time to proper data types
- Fixed one date stored in a different format (day-month-year)
- Confirmed that the 112 blank resolved dates are unresolved tickets, matching the "Pending" SLA status
- Checked for duplicates and nulls (none found)

## Key Findings

- 300 tickets: 188 closed, 112 open (60 Open, 52 In Progress)
- Overall SLA breach rate: 23.9% of closed tickets
- Critical tickets breach SLA the most (35.3%), compared with about 22-24% for other priorities
- Hardware issues take the longest to resolve (about 20.3 hours on average); password resets take about 1 hour
- Closed-ticket workload is uneven across the 10 agents, from 9 to 24 tickets each

## Dashboard

- **Overview:** ticket counts, SLA breach %, average resolution time, status, priority, category and monthly trend
- **Agent Performance:** tickets closed, resolution time and SLA breach rate by agent and department
- **Category & Trends:** category, priority and location breakdowns over time

![Dashboard](https://github.com/user-attachments/assets/71e597c8-6c14-4055-88b5-e7818aa7f121)

## Repository Structure

```
├── Tickets.xlsx       # Ticket data
├── Agents.xlsx        # Agent data
├── Employees.xlsx     # Employee data
├── Categories.xlsx    # Categories and SLA targets
├── itpro.sql          # Database creation and analysis queries
├── itproj.ipynb       # Python cleaning and analysis
├── itpro.pbix         # Power BI dashboard
└── README.md
```

## How to Run

1. Create the `itpro` database in MySQL and import the four Excel files as tables (save them as CSV first if needed).
2. Install the packages: `pip install jupyter pandas mysql-connector-python matplotlib`
3. Update the database password in `itproj.ipynb`, then run it.
4. Open `itpro.pbix` in Power BI Desktop.

## Author

Dharnish K | [LinkedIn](https://linkedin.com/in/dharnish-k-a4296b283) | [GitHub](https://github.com/Dharnish0007) | dharanishtkd@gmail.com
