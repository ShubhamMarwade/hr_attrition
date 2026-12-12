# Employee Attrition Analysis

**Data:** Data: IBM HR Analytics Employee Attrition dataset (a fictional dataset created by IBM data scientists). Findings show association, not proof of cause.

## Method
1. Load the CSV into SQLite (`build.py`).
2. Answer business questions in `sql/queries.sql` using aggregation, CASE banding and filters.
3. Visualize in the dashboard (`hr_attrition_dashboard.html`); rebuild it in Power BI or Tableau for your portfolio.

## Key insights and recommendations
- Employees who work overtime leave at 30.5%, versus 10.4% for those who do not, nearly 3 times as often.
- Sales Representatives have the highest attrition by role at 39.8% (83 employees); Research Directors have the lowest at 2.5%.
- Employees in their first two years leave at 34.9%, falling to 10.4% after 10 years.
- Employees earning under 3K a month leave at 28.6%, versus 8.9% above 10K. Employees under 30 leave at 27.9%.
- Recommendations: review overtime workload in Sales and Lab roles, add a structured first-year onboarding and mentoring program, and review pay for the lowest income band.

## Run
`python build.py hr_attrition <csv_file> <table_name>`
