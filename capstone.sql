-- 1) Create three tables (if they don’t already exist):
--    a) Salesman table: store salesman id, name, city, commission.
--    b) Customer table: store customer id, customer name, city, grade, and salesman id.
--    c) Orders table: store order number, purchase amount, date, customer id, and salesman id.

-- 2) Insert sample data into each table:
--    a) Use `INSERT INTO ... VALUES` with multiple rows for Salesman.
--    b) Do the same for Customer.
--    c) Do the same for Orders.

-- 3) Write JOIN queries to fetch combined data:
--    a) Match customers and salesmen who are from the same city.
--    b) Link each customer to their salesman using salesman id.
--    c) Show orders where customer city and salesman city are different.
--    d) Show all orders along with customer names.

-- 4) Filtered reports:
--    a) Show customers (with their grade) where grade is present (not NULL).
--    b) Show customers + salesmen where commission lies between 0.12 and 0.14.
--    c) Calculate commission amount for orders where customer grade is 200 or more:
--       - Commission Amount = purchase amount * commission rate.

-- 5) Date-based query:
--    a) Show customer and order details for orders placed on a specific date.




DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Salesman;


CREATE TABLE IF NOT EXISTS Salesman (
    salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    commission TEXT );

INSERT INTO Salesman VALUES
("5001", "James Hoog", "New York", "0.15"),
("5002", "Nail Knite", "Paris", "0.13"),
("5005", "Pit Alex", "London", "0.11"),
("5006", "Mc Lyon", "Paris", "0.14"),
("5007", "Paul Adam", "Rome", "0.13"),
("5003", "Lausohn", "San Jose", "0.12");

CREATE TABLE IF NOT EXISTS Customer (
    customer_id TEXT,
    customer_name TEXT PRIMARY KEY,
    city TEXT,
    grade TEXT,
    salesman_id TEXT);

INSERT INTO Customer VALUES
("3002","nick rimando","New York","100","5001"),
("3007","brad davis","New York","200","5001"),
("3005","graham zusi","California","200","5002"),
("3008","julian green","London","300","5002"),
("3004","fabian johnson","Paris","300","5006"),
("3009","geoff cameron","Berlin","100","5003"),
("3003","jozy altidor","Moscow","200","5007"),
("3001","brad guzan","London","","5005");

CREATE TABLE IF NOT EXISTS Orders (
    order_number TEXT PRIMARY KEY,
    purchase_amount TEXT,
    order_date TEXT,
    customer_id TEXT,
    salesman_id TEXT);

INSERT INTO Orders VALUES
("70001","150.5","2012-10-05","3005","5002"),
("70009","270.65","2012-09-10","3001","5001"),
("70002","65.26","2012-10-05","3002","5003"),
("70004","110.5","2012-08-17","3009","5007"),
("70007","948.5","2012-09-10","3005","5005"),
("70005","2400.6","2012-07-27","3007","5006");

select * from Salesman;
select * from Customer;

select customer.customer_name, salesman.name, salesman.city 
from customer join salesman on LOWER(customer.city) = LOWER(salesman.city);

select customer.customer_name, salesman.name from customer 
join salesman on customer.salesman_id = salesman.salesman_id;

SELECT Customer.customer_name AS "Customer",
Customer.city AS "City",
Salesman.name AS "Salesman",
Salesman.commission
FROM Customer
JOIN Salesman ON Customer.salesman_id = Salesman.salesman_id
WHERE CAST(Salesman.commission AS REAL) BETWEEN 0.12 AND 0.14;

SELECT Orders.order_number, Customer.customer_name, Salesman.commission AS "Commission%",
CAST(Orders.purchase_amount AS REAL) * CAST(Salesman.commission AS REAL) AS "Commission"
FROM Orders
JOIN Salesman ON Orders.salesman_id = Salesman.salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE CAST(Customer.grade AS INTEGER) >= 200;

SELECT *
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id
WHERE Orders.order_date = '2012-10-05';
