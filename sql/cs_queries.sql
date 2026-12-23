-- Project 2: Customer Success SQL Analysis (SQLite)
-- Self-initiated project on fictional sample data. All companies, people and figures are made up.
-- "Today" for date questions is 31 December 2026, the end of the sample data.

-- =========================================================
-- Stage 4: Filtering with SELECT and WHERE
-- =========================================================

-- Q: Which customers are unhappy (NPS 6 or below)?
-- Finding: 8 customers are detractors.
SELECT account_name, segment, region, nps
FROM accounts
WHERE nps <= 6;

-- Q: Which customers have more than 500 licensed seats?
-- Finding: 6 customers; Palm Grove Assurance is the largest with 864 seats.
SELECT account_name, licensed_seats
FROM accounts
WHERE licensed_seats > 500;

-- Q: Which customers are promoters (NPS 9 or 10)?
-- Finding: 7 customers are promoters.
SELECT account_name, nps
FROM accounts
WHERE nps IN (9, 10);

-- Q: Which SMB customers are promoters?
-- Finding: 4 SMB promoters: Harbourline, Silver Oak, Willow and Saffron.
SELECT account_name, segment, nps
FROM accounts
WHERE nps > 8 AND segment = 'SMB';

-- Q: Which support tickets are open and critical?
-- Finding: 2 open critical tickets, for Brightshield Insurance and Crescent Life & Pensions.
SELECT ticket_id, account_id, category, status, priority
FROM support_tickets
WHERE status = 'Open' AND priority = 'Critical';

-- =========================================================
-- Stage 5: Sorting and summarising with ORDER BY and GROUP BY
-- =========================================================

-- Q: How many accounts does each CSM manage? Biggest first.
-- Finding: CSM A and CSM B manage 11 each; CSM C manages 8.
SELECT csm, COUNT(*) AS accounts
FROM accounts
GROUP BY csm
ORDER BY accounts DESC, csm;

-- Q: How many tickets are there in each category? Most common first.
-- Finding: Training requests are the most common (19); Policy rating the least (13).
SELECT category, COUNT(*) AS tickets
FROM support_tickets
GROUP BY category
ORDER BY tickets DESC;

-- Q: Which region has the most licensed seats in total?
-- Finding: US 3,426, India 2,169, UK 1,976.
SELECT region, SUM(licensed_seats) AS total_seats
FROM accounts
GROUP BY region
ORDER BY total_seats DESC;

-- Q: How many unhappy customers (NPS 6 or below) are there in each segment?
-- Finding: Mid-Market 5, Enterprise 2, SMB 1. Mid-Market needs the most attention.
SELECT segment, COUNT(*) AS unhappy
FROM accounts
WHERE nps <= 6
GROUP BY segment
ORDER BY unhappy DESC;

-- =========================================================
-- Stage 6: Combining tables with JOIN
-- =========================================================

-- Q: Which 5 customers had the lowest adoption in December?
-- Finding: Pebble Creek 41.7%, Crescent 42.6%, Orchid 43.0%, Brightshield 44.4%, Coastal Shield 45.7%.
SELECT a.account_name,
       a.segment,
       ROUND(100.0 * u.active_users / u.licensed_users, 1) AS adoption_pct
FROM accounts a
JOIN monthly_usage u ON a.account_id = u.account_id
WHERE u.month = '2026-12'
ORDER BY adoption_pct
LIMIT 5;
