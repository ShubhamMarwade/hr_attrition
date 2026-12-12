# Employee Attrition Analysis (HR Analytics)

**Live dashboard:** https://shubhammarwade.github.io/hr_attrition/

**Business question:** Which employees are leaving, and what should HR change to retain them?

**Data:** IBM HR Analytics Employee Attrition dataset, 1,470 employees (a fictional dataset created by IBM data scientists).

**Tools:** SQL (SQLite), Python, Pandas, HTML/Chart.js dashboard

## Key insights
- Overall attrition is 16.1%.
- Employees who work overtime leave at 30.5%, versus 10.4% for those who do not (nearly 3x).
- Sales Representatives have the highest attrition by role at 39.8% (83 employees); Research Directors the lowest at 2.5%.
- Employees in their first two years leave at 34.9%, falling to 10.4% after 10 years.
- Employees earning under 3K a month leave at 28.6%, versus 8.9% above 10K. Employees under 30 leave at 27.9%.

## Recommendations
- Review overtime workload in Sales and Laboratory roles.
- Add a structured first-year onboarding and mentoring program.
- Review pay for the lowest income band.

*These findings show association, not proof of cause.*

## Project structure
- `data/` source CSV and exported query results
- `sql/queries.sql` all analysis queries
- `build.py` loads the CSV into SQLite, runs the queries, exports `results.json`
- `index.html` dashboard

## Run
```
pip install pandas
python build.py . employee_attrition.csv emp
```
