-- Project 2: Customer Success SQL Analysis (SQLite)
-- Setup script: creates the four empty tables with the right column types.
-- After running it, import each CSV from the data folder into the table of the same name
-- (DB Browser for SQLite: File > Import > Table from CSV file).
-- Self-initiated project on fictional sample data.

CREATE TABLE IF NOT EXISTS "accounts" (
	"account_id"	TEXT,
	"account_name"	TEXT,
	"segment"	TEXT,
	"line_of_business"	TEXT,
	"region"	TEXT,
	"licensed_seats"	INTEGER,
	"csm"	TEXT,
	"contract_start"	TEXT,
	"renewal_date"	TEXT,
	"products_used"	INTEGER,
	"nps"	INTEGER
);

CREATE TABLE IF NOT EXISTS "monthly_usage" (
	"account_id"	TEXT,
	"month"	TEXT,
	"licensed_users"	INTEGER,
	"active_users"	INTEGER,
	"logins"	INTEGER,
	"policies_claims_processed"	INTEGER,
	"features_used"	INTEGER
);

CREATE TABLE IF NOT EXISTS "support_tickets" (
	"ticket_id"	TEXT,
	"account_id"	TEXT,
	"opened_date"	TEXT,
	"priority"	TEXT,
	"category"	TEXT,
	"status"	TEXT,
	"days_to_resolve"	TEXT
);

CREATE TABLE IF NOT EXISTS "arr_movements" (
	"account_id"	TEXT,
	"fiscal_year"	TEXT,
	"starting_arr"	INTEGER,
	"new_logo_arr"	INTEGER,
	"expansion"	INTEGER,
	"contraction"	INTEGER,
	"churn"	INTEGER,
	"ending_arr"	INTEGER
);
