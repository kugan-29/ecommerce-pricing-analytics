CREATE DATABASE fake_discount;
USE fake_discount;

CREATE TABLE price_snapshot (
    product_id    VARCHAR(5) PRIMARY KEY,
    product_name  VARCHAR(150) NOT NULL,
    category      VARCHAR(30) NOT NULL,
    mrp           DECIMAL(10,2) NOT NULL,
    price         DECIMAL(10,2) NOT NULL,
    avg_90d       DECIMAL(10,2) NOT NULL,
    low_90d       DECIMAL(10,2) NOT NULL,
    high_90d      DECIMAL(10,2) NOT NULL,
    snapshot_date DATE NOT NULL
);

SHOW TABLES;

USE fake_discount;
DELETE FROM price_snapshot;

INSERT INTO price_snapshot (product_id, product_name, category, mrp, price, avg_90d, low_90d, high_90d, snapshot_date) VALUES
('P001','Apple iPhone 16 (128GB, White)','Electronics',89900.00,76990.00,80339.00,76990.00,89900.00,'2026-12-04'),
('P002','Samsung Galaxy S25 (Titanium colour per link)','Electronics',129999.00,104999.00,100168.00,94999.00,114999.00,'2026-12-04'),
('P003','OnePlus 13R','Electronics',89999.00,69999.00,67580.00,64999.00,69999.00,'2026-12-04'),
('P004','Redmi 10000mAh HyperCharge (Stealth)','Electronics',74999.00,58999.00,56759.00,55998.00,58999.00,'2026-12-04'),
('P005','Nothing Phone (3a Lite) 8GB, 128GB, Black','Electronics',29999.00,28190.00,28206.00,19100.00,29900.00,'2026-12-04'),
('P006','NAME PENDING (mobile link)','Electronics',4999.00,1499.00,1523.00,1299.00,2878.00,'2026-12-04'),
('P007','Noise Wireless AI-Powered Bluetooth','Electronics',4999.00,4999.00,4318.00,3499.00,4999.00,'2026-12-04'),
('P008','Noise Adaptive Spatial Tracking','Electronics',9999.00,7999.00,8273.00,6999.00,9999.00,'2026-12-04'),
('P009','Samsung SSD MZ-V9P1T0CW (1TB)','Electronics',39999.00,35049.00,39155.00,35049.00,39999.00,'2026-12-04'),
('P010','NAME PENDING (mobile link)','Electronics',12937.00,7674.00,6890.00,4999.00,8635.00,'2026-12-04'),
('P011','HP OmniBook Laptop','Electronics',169000.00,103800.00,106835.00,103800.00,107799.00,'2026-12-04'),
('P012','Lenovo IdeaPad i5-13420H (83K101MFIN)','Electronics',137690.00,74990.00,71809.00,64990.00,75960.00,'2026-12-04'),
('P013','Optimist Inverter AC (ODU-SUHC48ZV)','Home Appliances',65000.00,42990.00,40018.00,35990.00,42990.00,'2026-12-04'),
('P014','Samsung Convertible Inverter Refrigerator (RT40H28U3THL)','Home Appliances',35999.00,29990.00,28920.00,27490.00,30490.00,'2026-12-04'),
('P015','LG Automatic Washing Machine (T80VBMB4Z)','Home Appliances',28990.00,21990.00,21461.00,19250.00,25862.00,'2026-12-04'),
('P017','Dyson V8 Absolute Cord-Free Vacuum Cleaner','Home Appliances',43900.00,29899.00,29899.00,27899.00,36900.00,'2026-12-04'),
('P018','NESTER Steamlock Multi-Function Air Fryer','Home Appliances',24000.00,18998.00,18510.00,15998.00,24000.00,'2026-12-04'),
('P019','Stahl Triply Stainless Steel Cooker','Home Appliances',8580.00,7299.00,7010.00,5890.00,7299.00,'2026-12-04'),
('P020','Crompton Instant Advance (heater)','Home Appliances',4799.00,2909.00,2856.00,2299.00,3426.00,'2026-12-04'),
('P021','Bajaj Majesty Oil Filled Radiator Heater','Home Appliances',20680.00,10999.00,10999.00,10999.00,12890.00,'2026-12-04'),
('P022','KENT Supreme Alkaline Water Purifier (Black)','Home Appliances',26500.00,15599.00,15069.00,13499.00,17949.00,'2026-12-04'),
('P023','Panasonic MX-AV425CB Juicer Mixer Grinder','Home Appliances',9995.00,7194.00,7097.00,5975.00,7790.00,'2026-12-04'),
('P024','Morphy Richards Rotisserie Convection OTG','Home Appliances',18999.00,8640.00,8231.00,6770.00,13890.00,'2026-12-04'),
('P025','Symbol Premium Stretch Regular Jeans (Blue)','Fashion',2999.00,1199.00,1325.00,1099.00,1809.00,'2026-12-04'),
('P026','Symbol Premium Non-Iron Cotton Formal Shirt','Fashion',2599.00,1149.00,1191.00,999.00,2059.00,'2026-12-04'),
('P027','ASICS Running Shoes (Midnight / Vivid Coral)','Fashion',5999.00,2400.00,2892.00,2400.00,4191.00,'2026-12-04'),
('P028','PUMA Glidepacer Lightweight Running Shoes','Fashion',8999.00,4049.00,4396.00,4048.00,5399.00,'2026-12-04'),
('P029','INKD Women''s Front Pocket Straight Pants','Fashion',2499.00,899.00,1020.00,899.00,1029.00,'2026-12-04'),
('P030','BIBA Printed Straight Kurta with Dupatta (Coral)','Fashion',2999.00,1469.00,1420.00,1170.00,2999.00,'2026-12-04'),
('P031','PUMA Softride Cushioned Comfort Shoes','Fashion',6999.00,2204.00,2576.00,2204.00,6999.00,'2026-12-04'),
('P032','NAME PENDING (mobile link)','Fashion',3999.00,2119.00,3154.00,1999.00,3999.00,'2026-12-04'),
('P033','NAME PENDING (mobile link)','Fashion',2999.00,1698.00,1666.00,1599.00,1799.00,'2026-12-04'),
('P034','NAME PENDING (mobile link)','Fashion',7999.00,1051.00,978.00,945.00,1599.00,'2026-12-04');

SELECT COUNT(*) AS total_rows FROM price_snapshot;

SELECT * FROM price_snapshot LIMIT 5; 

SELECT COUNT(*) FROM price_snapshot;

SELECT category, COUNT(*) AS products
FROM price_snapshot
GROUP BY category; 

SELECT product_id, product_name,
       ROUND((mrp - price) / mrp * 100, 1) AS advertised_pct
FROM price_snapshot; 

SELECT product_id, product_name,
       ROUND((avg_90d - price) / avg_90d * 100, 1) AS real_pct
FROM price_snapshot; 

SELECT category,
       ROUND(AVG((mrp - price) / mrp * 100), 1) AS avg_advertised,
       ROUND(AVG((avg_90d - price) / avg_90d * 100), 1) AS avg_real
FROM price_snapshot
GROUP BY category; 

SELECT product_id, product_name,
       ROUND((mrp - price) / mrp * 100 - (avg_90d - price) / avg_90d * 100, 1) AS gap
FROM price_snapshot
ORDER BY gap DESC
LIMIT 5; 

SELECT COUNT(*) AS above_avg
FROM price_snapshot
WHERE price > avg_90d; 

SELECT verdict, COUNT(*) AS products
FROM (
    SELECT CASE
        WHEN price >= mrp THEN 'No discount'
        WHEN (avg_90d - price) / avg_90d >= 0.5 * (mrp - price) / mrp THEN 'Genuine'
        WHEN (avg_90d - price) / avg_90d >= 0.2 * (mrp - price) / mrp THEN 'Partly genuine'
        ELSE 'Misleading'
    END AS verdict
    FROM price_snapshot
) t
GROUP BY verdict;