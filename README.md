# MedStock — Medicine Inventory Management System

A clean, self-contained **HTML5 / CSS3 / JavaScript** inventory management frontend paired with a **relational SQL database schema** for structured pharmacy and clinic stock tracking.

## Features

- **Structured Records (`index.html`)**: Track Batch ID, Medicine Name, Dosage Form, Category, Stock Quantity, Reorder Level, Expiry Date, Unit Price (₹), and Supplier.
- **Live KPI Visibility**: Instant totals for active SKUs, stock units, low-stock alerts, expiring/expired batches, and inventory value.
- **Search, Filter & Sort**: Filter by category or stock status (`In Stock`, `Low Stock`, `Expiring Soon`, `Expired`) and sort by name, quantity, or expiry date.
- **Quick Stock Adjustments & Audit Log**: Adjust quantities inline (`−` / `+`), edit/delete batches, and inspect the timestamped **Stock Movement Log**. Data persists automatically via browser `localStorage`.
- **CSV Export**: Download a clean backup spreadsheet (`medstock_inventory.csv`) in one click.
- **Database Schema (`database/schema.sql`)**: Ready-to-import relational tables (`suppliers`, `medicines`, `stock_transactions`) compatible with SQLite, PostgreSQL, or MySQL.

## GitHub Pages Deployment

1. Extract the zip and push to your repository's `main` branch.
2. Open **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. The included `.github/workflows/deploy.yml` publishes `index.html` automatically.
