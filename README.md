# Customer Success SQL Analysis (SQLite)

Answering everyday Customer Success questions by writing SQL directly against a SaaS customer database.

> **Self-initiated project on fictional sample data.** All company names, people and figures are made up. This is not client or employer work.

## The business question

A Customer Success team at a fictional company selling policy, claims and billing software to insurers wants answers it can pull straight from the data:

1. Which customers are unhappy, and where are they concentrated?
2. Which accounts are using the product least?
3. Where is support demand coming from, and which problems are still open?
4. How is the workload spread across the CSM team?

## The data

The same fictional portfolio as my [Power BI dashboard project](https://github.com/tansaras08/cs-health-dashboard-powerbi): 30 insurance-software customers across three segments and three regions.

| Table | What it holds | Rows |
|---|---|---|
| `accounts` | Segment, region, licensed seats, CSM, contract and renewal dates, NPS | 30 |
| `monthly_usage` | Licensed and active users, logins and features used per month, July to December 2026 | 176 |
| `support_tickets` | Opened date, priority, category, status and days to resolve | 97 |
| `arr_movements` | FY2026 starting ARR, expansion, contraction, churn and ending ARR | 30 |

## What I built

- A SQLite database built from four CSV files, with a setup script that gives every column the right type
- 10 queries, each saved under the business question it answers and the finding it produced
- **SQL skills used:** `SELECT`, `WHERE`, `IN`, `AND`, `ORDER BY`, `LIMIT`, `GROUP BY`, `COUNT`, `SUM`, `ROUND`, `JOIN` and calculated columns

**Tools:** SQLite, DB Browser for SQLite

## Example query

**Which 5 customers had the lowest adoption in December?** Adoption is active users divided by licensed users, so this query joins the usage table to the accounts table and calculates it for each customer.

```sql
SELECT a.account_name,
       a.segment,
       ROUND(100.0 * u.active_users / u.licensed_users, 1) AS adoption_pct
FROM accounts a
JOIN monthly_usage u ON a.account_id = u.account_id
WHERE u.month = '2026-12'
ORDER BY adoption_pct
LIMIT 5;
```

| account_name | segment | adoption_pct |
|---|---|---|
| Pebble Creek Mutual | SMB | 41.7 |
| Crescent Life & Pensions | Mid-Market | 42.6 |
| Orchid Life Insurance | Mid-Market | 43.0 |
| Brightshield Insurance | Mid-Market | 44.4 |
| Coastal Shield P&C | Mid-Market | 45.7 |

All 10 queries are in [sql/cs_queries.sql](sql/cs_queries.sql).

## Screenshots

Queries running in DB Browser for SQLite, each with its question and finding written above it.

**Which support tickets are open and critical?**

![Open critical tickets](images/03_open_critical_tickets.png)

**How many unhappy customers are there in each segment?**

![Unhappy customers by segment](images/07_unhappy_by_segment.png)

**How many tickets are there in each category?**

![Tickets by category](images/05_tickets_by_category.png)

More screenshots are in the [images](images) folder.

## Key findings

| Finding | What it means for the CS team |
|---|---|
| **8 of 30 customers are detractors (NPS 6 or below); 5 of them are Mid-Market.** | Mid-Market needs the most attention. |
| **The 5 lowest adopters are all below 46% active use in December; 4 of them are Mid-Market.** | Low usage and low satisfaction are concentrated in the same segment. |
| **2 critical support tickets are still open, for Brightshield and Crescent.** Both customers are also among the lowest adopters. | These two accounts need an escalation owner now. |
| **Training requests are the most common ticket type (19 of 97).** | Better onboarding could reduce support demand. |
| **CSM A and CSM B manage 11 accounts each; CSM C manages 8.** | Workload is fairly even, with some room on CSM C's book. |

## What I learned

- How to set up a database and load data with the right column types, so numbers sort and compare correctly.
- When to filter rows with `WHERE` and when to filter groups with `HAVING`, and the order in which SQL runs a query.
- How to combine tables with `JOIN` to answer questions that no single table can.

## Files in this repository

| Folder | Contents |
|---|---|
| [data](data) | The four sample data tables (CSV) and the finished SQLite database (`cs_portfolio.db`) |
| [sql](sql) | `create_tables.sql` (setup script) and `cs_queries.sql` (all queries, with questions and findings) |
| [images](images) | Screenshots of 8 queries running, with their results |

**To run it yourself:** open `data/cs_portfolio.db` in [DB Browser for SQLite](https://sqlitebrowser.org/) (free), go to **Execute SQL**, and paste any query from `cs_queries.sql`.
