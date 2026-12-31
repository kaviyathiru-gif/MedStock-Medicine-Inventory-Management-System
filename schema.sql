-- MedStock — Medicine Inventory Management System
-- Relational Database Schema (SQLite / PostgreSQL / MySQL compatible)

CREATE TABLE suppliers (
  supplier_id   INT PRIMARY KEY,
  supplier_name VARCHAR(120) NOT NULL,
  contact_phone VARCHAR(25),
  email         VARCHAR(120)
);

CREATE TABLE medicines (
  medicine_id   INT PRIMARY KEY,
  batch_no      VARCHAR(40) UNIQUE NOT NULL,
  name          VARCHAR(120) NOT NULL,
  dosage_form   VARCHAR(40) NOT NULL,
  category      VARCHAR(50) NOT NULL,
  quantity      INT NOT NULL CHECK (quantity >= 0),
  reorder_level INT NOT NULL DEFAULT 20,
  unit_price    DECIMAL(10, 2) NOT NULL,
  expiry_date   DATE NOT NULL,
  supplier_id   INT REFERENCES suppliers(supplier_id),
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stock_transactions (
  tx_id         INT PRIMARY KEY,
  medicine_id   INT NOT NULL REFERENCES medicines(medicine_id),
  tx_type       VARCHAR(20) NOT NULL, -- 'STOCK_IN' | 'DISPENSE' | 'ADJUST'
  qty_delta     INT NOT NULL,
  notes         VARCHAR(200),
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Seed Suppliers
INSERT INTO suppliers (supplier_id, supplier_name, contact_phone, email) VALUES
  (1, 'MedLife Distributors', '+91-98400-11223', 'orders@medlife.example'),
  (2, 'Apex Pharma Supply',   '+91-98401-44556', 'sales@apexpharma.example'),
  (3, 'SunCare Healthcare',   '+91-98402-77889', 'desk@suncare.example');

-- Seed Medicines
INSERT INTO medicines (medicine_id, batch_no, name, dosage_form, category, quantity, reorder_level, unit_price, expiry_date, supplier_id) VALUES
  (1, 'PAR-2601', 'Paracetamol 500mg',   'Tablet',  'Antipyretic', 180, 40,  2.50, '2027-10-15', 1),
  (2, 'AMX-2604', 'Amoxicillin 250mg',   'Capsule', 'Antibiotic',   18, 30, 14.00, '2027-05-20', 2),
  (3, 'MET-2512', 'Metformin 500mg',     'Tablet',  'Diabetes',     95, 35,  6.20, '2027-02-07', 3),
  (4, 'ATR-2602', 'Atorvastatin 10mg',   'Tablet',  'Cardiac',      64, 25, 11.50, '2027-08-08', 1),
  (5, 'VIT-2610', 'Vitamin D3 60K IU',   'Capsule', 'Vitamin / OTC',120,25, 32.00, '2027-11-16', 3);

-- Useful Queries
-- 1. Low-stock alerts
-- SELECT batch_no, name, quantity, reorder_level FROM medicines WHERE quantity <= reorder_level;
-- 2. Total inventory value
-- SELECT SUM(quantity * unit_price) AS total_value FROM medicines;
