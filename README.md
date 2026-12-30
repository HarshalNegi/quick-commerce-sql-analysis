# Quick Commerce Order & Operations Analytics (PostgreSQL)

End-to-end SQL analysis of **1 million orders** across **8 quick-commerce platforms** and **13 cities**, focused on market share, unit economics, delivery performance, discounting impact, and customer behavior.

## Tools & Tech Stack
* **Database:** PostgreSQL
* **Client:** pgAdmin 4
* **Techniques:** Window Functions (`DENSE_RANK()`, `PARTITION BY`), Statistical Aggregation (`CORR()`, `PERCENTILE_CONT`, `STDDEV_POP`), Conditional Aggregation (`FILTER (WHERE ...)`), `CASE WHEN` Bucketing, `NULLIF`, and Subqueries

## Repository Structure
```text
quick-commerce-sql-analysis/
├── README.md
├── sql/
│   └── quick_commerce_analysis.sql      # Master script (Phase 0 to Q8)
└── outputs/                             # Exported CSV results for each query
    ├── q0a_distinct_order_count.csv
    ├── q0b_data_audit_nulls_minmax.csv
    ├── q1_company_market_share.csv
    ├── q2_company_aov_comparison.csv
    ├── q3_company_rating_distribution.csv
    ├── q4a_delivery_time_rating_corr.csv
    ├── q4b_delivery_time_buckets.csv
    ├── q5a_swiggy_mumbai_category_rank.csv
    ├── q5b_category_rank_by_city.csv
    ├── q6_discount_effectiveness.csv
    ├── q7_city_unit_economics.csv
    └── q8_payment_method_analysis.csv