USE College;

CREATE TABLE IF NOT EXISTS Sales_Transcation
(Txn_ID INT PRIMARY KEY,
Customer_ID VARCHAR(50),
Customer_Name VARCHAR(50),
Product_ID VARCHAR(50),
Quantity INT NULL,
Txn_Amount INT NULL, 
Txn_Date DATE,
City VARCHAR(50)
);

INSERT INTO Sales_Transcation (Txn_ID, Customer_ID, Customer_Name, Product_ID, Quantity, Txn_Amount, Txn_Date, City) VALUES
(201,"C101","Rahul Mehta","P11",2,4000,"2025-12-01","Mumbai"),
(202,"C102","Anjali Rao","P12",1,1500,"2025-12-01","Bengaluru"),
(203,"C101","Rahul Mehta","P11",2,4000,"2025-12-01","Mumbai"),
(204,"C103","Suresh Iyer","P13",3,6000,"2025-12-02","Chennai"),
(205,"C104","Neha Singh","P14",NULL,2500,"2025-12-02","Delhi"),
(206,"C105",NULL,"P15",1,NULL,"2025-12-03","Pune"),
(207,"C106","Amit Verma","P16",1,1800,NULL,"Pune"),
(208,"C101","Rahul Mehta","P11",2,4000,"2025-12-01","Mumbai");

SELECT * FROM Sales_Transcation;

SELECT 
Customer_ID, Product_ID, Txn_Date, Txn_Amount,
COUNT(*) AS Duplicate_Count
FROM Sales_Transcation
GROUP BY Customer_ID, Product_ID, Txn_Date, Txn_Amount
HAVING COUNT(*) > 1;

SELECT DISTINCT S.Customer_ID
FROM Sales_Transcation S
LEFT JOIN Customer_Master C
ON S.Customer_ID = C.CustomerID
WHERE C.CustomerID IS NULL;

## Question - 8

CREATE TABLE IF NOT EXISTS Customer_master
(CustomerID VARCHAR(50),
CustomerName VARCHAR(50),
City VARCHAR(50)
);

INSERT INTO Customer_master VALUES
("C101","Rahul Mehta","Mummbai"),
("C102","Ajnali Rao","Bengaluru"),
("C103","Suresh Iyer","Chennai"),
("C104","Neha Singh","Delhi");

SELECT * FROM Customer_master;

## A foreign key value (Customer_ID) exists in Sales_Transcation,but does not exist in Customer_Master

SELECT DISTINCT S.Customer_ID
FROM Sales_Transcation S
LEFT JOIN Customer_Master C
ON S.Customer_ID = C.CustomerID
WHERE C.CustomerID IS NULL;

## This query identifies all Customer_ID values in Sales_Transcation that do not have a matching record in Customer_Master, 
## thereby detecting referential integrity violations.
