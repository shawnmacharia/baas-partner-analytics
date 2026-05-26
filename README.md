# BaaS Partner Performance & API Health Dashboard

A SQL project simulating the internal analytics tooling used by a Banking-as-a-Service (BaaS) product team to monitor fintech partner health, API performance, and transaction activity.

---

## Business Context

Banks offering Banking-as-a-Service embed their financial infrastructure into third-party fintech products — wallets, lenders, SACCOs, and savings apps. The product team needs daily visibility into which partners are performing, which are stalling, and where intervention is needed.

This project answers five real operational questions that a BaaS Product Assistant would track every week:

| #   | Business Question                                            | SQL Concept Used                                  |
| --- | ------------------------------------------------------------ | ------------------------------------------------- |
| 1   | Which partners are stuck in onboarding?                      | `LEFT JOIN`, `GROUP BY`, calculated percentage    |
| 2   | Who generates the most transaction volume?                   | `SUM`, `TOP N`, `ORDER BY`                        |
| 3   | Which partners have poor API health?                         | `CASE WHEN`, error rate calculation, `ROUND`      |
| 4   | Are any partners flagged for suspicious activity?            | Failed transaction ratio, conditional aggregation |
| 5   | Which account managers have unresolved high-severity issues? | `WHERE resolved_at IS NULL`, `GROUP BY`           |

---

## Database Schema

Five tables modelling a real BaaS operational database:

- **partners** — registered fintech companies using the bank's BaaS platform
- **api_logs** — every API call made by a partner, with status code and response time
- **transactions** — all financial transactions routed through the platform
- **onboarding_milestones** — KYC and activation steps each partner must complete
- **partner_issues** — logged technical and payment problems, with severity and resolution status

## Files

```
baas-partner-analytics/
├── database schema design.sql        # CREATE TABLE statements with constraints and comments
├── seed.sql          # INSERT statements with 12 partners, API logs, transactions, issues
├── queries.sql       # Core analytical queries answering all 5 business questions
└── README.md
```

---

## Tools Used

- **SQL Server Management Studio (SSMS)** — query development and testing
- **T-SQL (Microsoft SQL Server)** — schema design, constraints, analytical queries
- **Git & GitHub** — version control and portfolio publishing

---

_Built as a portfolio project demonstrating SQL analytics skills relevant to a Product Assistant – BaaS role in the Kenyan fintech and digital banking ecosystem._
