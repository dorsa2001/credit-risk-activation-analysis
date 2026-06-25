# Credit Risk & Customer Activation Analysis

A SQL-based case study analyzing customer credit applications to understand
activation rates, risk distribution, and channel performance. The goal was
to answer key business questions about which customer segments convert
successfully and where risk is concentrated.

## Business Questions

1. What is the monthly activation rate, and is there a trend over time?
2. Which credit class has the lowest activation rate, and why?
3. Which provinces are most risk-prone?
4. How is application volume trending, and what's the forecast going forward?
5. What additional patterns exist between age, credit score, and channel type?

## Tools & Environment

- **SQLite** as the database engine
- **DB Browser for SQLite** as the GUI
- CSV/Excel source files imported as relational tables
- `ACCOUNT_NO` used as the primary key for joins between the applications
  and credit risk tables

## Methodology

- Calculated activation rate as `activated applications ÷ total applications`,
  where an application counts as activated once a start date is populated
- Used conditional aggregation (`CASE WHEN` + `COUNT`) to compute rates
  directly in SQL rather than post-processing in another tool
- Segmented activation rate by credit class, province, and acquisition channel
- Applied a linear trend to forecast future application volume

## Key Findings

- Activation rate fluctuates month-to-month with no consistent upward or
  downward pattern, suggesting seasonality or external factors rather than
  a structural trend
- One credit class showed a 0% activation rate, consistent with an
  automatic-decline policy for that risk tier
- Two provinces showed a noticeably higher concentration of higher-risk
  credit classes compared to the other two
- Application volume is volatile month-to-month but trending upward overall;
  a linear forecast was used to project the following year
- The 50+ age group had the highest average credit score, but the 41–50
  age group had the most activated applications
- Applications through the dealer channel had a higher activation rate than
  other channels in nearly every province

## Files in This Repo

| File | Description |
|---|---|
| `queries.sql` | All SQL queries used in the analysis |
| `presentation.pdf` | Summary slides with findings and visuals |
| `forecast_chart.pdf` | Application volume forecast chart |

## Note on Data

The underlying dataset was provided as part of a private case study and is
not included in this repository. Only the analysis queries, methodology,
and findings are shared here.
