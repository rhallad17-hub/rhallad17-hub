create database Supply_Chain_Analysis;
USE Supply_Chain_Analysis;

CREATE TABLE supply_chain_data (
    Date_Sales DATE,
    All_Region VARCHAR(50),
    All_Category VARCHAR(50),
    Supplier VARCHAR(50),
    Warehouse VARCHAR(50),
    Order_Status VARCHAR(50),
    Units_Sold INT,
    Inventory_Level INT,
    Transportation_Cost FLOAT,
    Order_Accuracy BOOLEAN,
    Lead_Time INT,
    Backorder BOOLEAN,
    `Cost_of_Goods Sold (COGS)` FLOAT,
    Average_Inventory FLOAT,
    Warehouse_Capacity INT
);
select * from supply_chain_data;

RENAME TABLE `1 inventory_supply_chain_mang.` TO inventory_supply_chain_mang;
select count(*) from inventory_supply_chain_mang;

select * from inventory_supply_chain_mang;

USE Supply_Chain_Analysis;

DESCRIBE inventory_supply_chain_mang;

USE Supply_Chain_Analysis;
# Total units sold..............................
SELECT
    SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_supply_chain_mang;

#  Total Inventory Level...................
SELECT SUM(Inventory_Level) AS Total_Inventory
FROM inventory_supply_chain_mang;

# Total Transportation Cost..............
SELECT SUM(Transportation_Cost) AS Total_Transportation_Cost
FROM inventory_supply_chain_mang;

# Average Lead Time..................
SELECT AVG(Lead_Time) AS Average_Lead_Time
FROM inventory_supply_chain_mang;

# Order Accuracy Percentage........

SELECT
    100.0 * SUM(CASE WHEN Order_Accuracy like '%TRUE%' THEN 1 ELSE 0 END)
    / COUNT(*) AS Order_Accuracy_Percentage
FROM inventory_supply_chain_mang;

# Warehouse Utilization Percentage.........
SELECT
    100.0 * SUM(Inventory_Level)
    / NULLIF(SUM(Warehouse_Capacity), 0) AS Warehouse_Utilization_Percentage
FROM inventory_supply_chain_mang;

# Inventory Turnover....
SELECT
    SUM(`Cost_of_Goods Sold (COGS)`)
    / NULLIF(AVG(Average_Inventory), 0) AS Inventory_Turnover
FROM inventory_supply_chain_mang;

# Units Sold by Region
SELECT
    All_Region,
    SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_supply_chain_mang
GROUP BY All_Region
ORDER BY Total_Units_Sold DESC;

# Units Sold by Category
SELECT
    All_Category,
    SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_supply_chain_mang
GROUP BY All_Category
ORDER BY Total_Units_Sold DESC;

# Orders by Status.........
SELECT
    Order_Status,
    COUNT(*) AS Order_Count
FROM inventory_supply_chain_mang
GROUP BY Order_Status
ORDER BY Order_Count DESC;

# Inventory by Warehouse
SELECT
    Warehouse,
    SUM(Inventory_Level) AS Total_Inventory,
    SUM(Warehouse_Capacity) AS Total_Capacity,
    100.0 * SUM(Inventory_Level)
        / NULLIF(SUM(Warehouse_Capacity), 0) AS Utilization_Percentage
FROM inventory_supply_chain_mang
GROUP BY Warehouse
ORDER BY Total_Inventory DESC;

# Transportation Cost by Supplier
SELECT
    Supplier,
    SUM(Transportation_Cost) AS Total_Transportation_Cost
FROM inventory_supply_chain_mang
GROUP BY Supplier
ORDER BY Total_Transportation_Cost DESC;
