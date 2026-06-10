# AWS Purchase-Management Database (SQL)

> A normalized MySQL schema (12 linked tables) modeling an end-to-end cloud purchase-management workflow.

`MySQL` · `SQL` · relational modeling · normalization · ER design

**Che-Wei Lee** — M.S. in Data Analytics Engineering, Northeastern University

## Highlights

- Designed a **normalized MySQL database with 12 linked tables** — customers, accounts, services, purchases, invoices, payments, usage, support tickets, employees, and regions.
- Modeled the full **customer → account → purchase → invoice → payment** lifecycle with proper **PK/FK constraints** and a **many-to-many junction table**.
- Captured **price-at-purchase separately from catalog price** so historical billing stays correct even when prices change.
- Documented the design with an **ER diagram** (rendered below) and shipped runnable schema + sample data.

---

## Entity-Relationship Diagram

```mermaid
erDiagram
    customer ||--o{ aws_account : "owns"
    customer ||--o{ purchase : "makes"
    customer ||--o{ support_ticket : "opens"
    customer ||--o{ account_manager_assignment : "is assigned"
    employee ||--o{ account_manager_assignment : "manages"
    aws_service ||--o{ purchase : "purchased as"
    aws_service ||--o{ usage_log : "used in"
    aws_account ||--o{ usage_log : "generates"
    aws_account ||--o{ account_region : "deployed in"
    region ||--o{ account_region : "hosts"
    purchase ||--o{ invoice : "billed by"
    invoice ||--o{ payment : "settled by"

    customer {
        int customer_id PK
        string company_name
        string billing_address
        string tax_id
    }
    aws_account {
        int account_id PK
        int customer_id FK
        string account_name
    }
    aws_service {
        int service_id PK
        string service_name
        string category
        decimal current_unit_price
    }
    purchase {
        int purchase_id PK
        int customer_id FK
        int service_id FK
        date purchase_date
        decimal unit_price_at_purchase
    }
    invoice {
        int invoice_id PK
        int purchase_id FK
        decimal total_amount
        string payment_status
    }
    payment {
        int payment_id PK
        int invoice_id FK
        string payment_method
        decimal amount_paid
    }
    support_ticket {
        int ticket_id PK
        int customer_id FK
        string priority_level
        string status
    }
    employee {
        int employee_id PK
        string department
    }
    account_manager_assignment {
        int assignment_id PK
        int customer_id FK
        int employee_id FK
    }
    usage_log {
        int usage_id PK
        int account_id FK
        int service_id FK
        int usage_hours
        decimal cost
    }
    region {
        int region_id PK
        string region_name
        string country
    }
    account_region {
        int account_id PK
        int region_id PK
    }
```

---

## Tables (12)

| Table | Purpose | Key relationships |
|---|---|---|
| `customer` | Companies buying AWS services | — |
| `aws_account` | AWS accounts owned by a customer | → `customer` |
| `aws_service` | Catalog of services + unit price | — |
| `purchase` | A service purchase by a customer (price captured at purchase time) | → `customer`, `aws_service` |
| `invoice` | Invoice generated for a purchase | → `purchase` |
| `payment` | Payment settling an invoice | → `invoice` |
| `support_ticket` | Customer support requests | → `customer` |
| `employee` | Internal staff (account managers) | — |
| `account_manager_assignment` | Which employee manages which customer | → `customer`, `employee` |
| `usage_log` | Per-account service usage & cost | → `aws_account`, `aws_service` |
| `region` | AWS regions | — |
| `account_region` | **Junction table** — accounts ↔ regions (many-to-many) | → `aws_account`, `region` |

**Design notes:** prices are stored on `purchase` (`unit_price_at_purchase`) separately from the live catalog price on `aws_service` (`current_unit_price`) so historical billing stays correct even when prices change. The `account_region` junction table resolves the many-to-many relationship between accounts and regions.

---

## Example Queries

```sql
-- Total spending per customer
SELECT c.company_name, SUM(p.unit_price_at_purchase) AS total_spending
FROM purchase p
JOIN customer c ON p.customer_id = c.customer_id
GROUP BY c.company_name
ORDER BY total_spending DESC;

-- Purchase count and average spend per customer
SELECT c.company_name,
       COUNT(p.purchase_id)               AS purchase_count,
       AVG(p.unit_price_at_purchase)       AS avg_spending
FROM customer c
JOIN purchase p ON p.customer_id = c.customer_id
GROUP BY c.company_name;

-- Outstanding invoices (billed but not fully paid)
SELECT i.invoice_id, c.company_name, i.total_amount, i.payment_status
FROM invoice i
JOIN purchase p ON i.purchase_id = p.purchase_id
JOIN customer c ON p.customer_id = c.customer_id
WHERE i.payment_status <> 'Paid';
```

---

## How to Run

**Requirements:** MySQL 8.x (or compatible).

```bash
mysql -u root -p < aws_schema.sql     # creates the database + 12 tables
mysql -u root -p < sample_data.sql    # loads sample rows
```

Then connect to the `aws_purchase_management` database and run the queries above.

---

## Files

```
aws-purchase-management-db/
├── README.md         ← this file
├── aws_schema.sql    ← database + 12 table definitions (PKs, FKs)
└── sample_data.sql   ← sample data inserts
```
