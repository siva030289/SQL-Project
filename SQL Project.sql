create database inventory_db;
use inventory_db;
CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  phone VARCHAR(15) NOT NULL,
  address VARCHAR(200) NOT NULL
);

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(25) NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  quantity INT NOT NULL
);

CREATE TABLE Departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(50) NOT NULL
);

CREATE TABLE Locations (
  location_id INT PRIMARY KEY,
  location_name VARCHAR(75) NOT NULL,
  address VARCHAR(200) NOT NULL
);

CREATE TABLE Salary (
  job_id INT PRIMARY KEY,
  job_title VARCHAR(50) NOT NULL,
  min_salary DECIMAL(10, 2) NOT NULL,
  max_salary DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Employees (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  job_id INT NOT NULL,
  salary DECIMAL(10, 2) NOT NULL,
  department_id INT,
  manager_id INT,
  location_id INT,
  FOREIGN KEY (job_id) REFERENCES Salary(job_id),
  FOREIGN KEY (department_id) REFERENCES Departments(department_id),
  FOREIGN KEY (manager_id) REFERENCES Employees(employee_id),
  FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

CREATE TABLE Attendance (
  attendance_id INT PRIMARY KEY,
  employee_id INT NOT NULL,
  attendance_date DATE NOT NULL,
  attendance_status VARCHAR(20) NOT NULL CHECK(attendance_status IN ('Present', 'Absent', 'Late', 'Leave')),
  FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Payroll (
  payroll_id INT PRIMARY KEY,
  employee_id INT NOT NULL,
  payroll_date DATE NOT NULL,
  basic_salary DECIMAL(10, 2) NOT NULL,
  allowances DECIMAL(10, 2) NOT NULL,
  deductions DECIMAL(10, 2) NOT NULL,
  net_salary DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Deductions (
  deduction_id INT PRIMARY KEY,
  employee_id INT NOT NULL,
  deduction_type VARCHAR(100) NOT NULL,
  deduction_amount DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Benefits (
  benefit_id INT PRIMARY KEY,
  employee_id INT NOT NULL,
  benefit_type VARCHAR(100) NOT NULL,
  benefit_amount DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);


CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  total DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
  order_item_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Suppliers (
  supplier_id INT PRIMARY KEY,
  supplier_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  phone VARCHAR(15) NOT NULL,
  address VARCHAR(200) NOT NULL
);

CREATE TABLE Inventory (
  inventory_id INT PRIMARY KEY,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  location_id INT NOT NULL,
  FOREIGN KEY (product_id) REFERENCES Products(product_id),
  FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

CREATE TABLE Purchase_Orders (
  purchase_order_id INT PRIMARY KEY,
  supplier_id INT NOT NULL,
  order_date DATE NOT NULL,
  total DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

CREATE TABLE Purchase_Order_Items (
  purchase_order_item_id INT PRIMARY KEY,
  purchase_order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (purchase_order_id) REFERENCES Purchase_Orders(purchase_order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO Customers (customer_id, customer_name, email, phone, address)
VALUES
  (1, 'Acme Inc.', 'acme@example.com','123-456-7890', '123 Main St'),
  (2, 'XYZ Corp.', 'xyz@example.com','987-654-3210', '456 Elm St'),
  (3, 'ABC Ltd.', 'abc@example.com','555-123-4567', '789 Oak St'),
  (4, 'Wolf Ind', 'wolf@example.com','789-345-4248', '811 Palm St'),
  (5, 'Vee Vrp', 'vee@example.com','341-765-9876', '556 Seaward Ave');

INSERT INTO Products (product_id, product_name, price, quantity)
VALUES
  (1, 'Mouse', 100.00, 10),
  (2, 'Keyboard', 200.00, 20),
  (3, 'Headphone', 300.00, 30);

INSERT INTO Departments (department_id, department_name)
VALUES
  (1, 'Sales'),
  (2, 'Marketing'),
  (3, 'IT'),
  (4, 'Operations'),
  (5, 'Finance');

INSERT INTO Locations (location_id, location_name, address)
VALUES
  (1, 'New York', '123 Main St'),
  (2, 'California', '456 Elm St'),
  (3, 'Chicago', '789 Oak St');

INSERT INTO Salary (job_id, job_title, min_salary, max_salary)
VALUES
  (1, 'Sales Manager', 50000.00, 100000.00),
  (2, 'Marketing Manager', 40000.00, 80000.00),
  (3, 'IT Manager', 60000.00, 120000.00),
  (4, 'Operations Manager', 70000, 140000),
  (5, 'Finance Manager', 75000, 150000);

INSERT INTO Employees (employee_id, first_name, last_name, email, hire_date, job_id, salary, department_id, manager_id, location_id)
VALUES
  (1, 'Paul','Smith', 'Paul.smith@example.com', '2020-01-01', 1, 70000.00, 1, NULL, 1),
  (2, 'Jane', 'Doe', 'jane.doe@example.com', '2020-02-01', 2, 55000.00, 2, 1, 2),
  (3, 'Bob', 'Johnson', 'bob.johnson@example.com', '2020-03-01', 3, 80000.00, 3, 1, 3),
  (4, 'Chris', 'Dale', 'chris.dale@example.com', '2021-05-1', 4, 90000.00, 4, 1, 2),
  (5, 'Jay', 'Mathew', 'jay.mathew@example.com', '2023-08-02', 5, 95000.00, 5, NULL, 1);

INSERT INTO Attendance (attendance_id, employee_id, attendance_date, attendance_status) VALUES 
(1, 1, '2024-10-01', 'Present'),
(2, 1, '2024-10-02', 'Present'),
(3, 1, '2024-10-03', 'Late'),
(4, 2, '2024-10-01', 'Present'),
(5, 2, '2024-10-02', 'Absent'),
(6, 3, '2024-10-01', 'Present'),
(7, 3, '2024-10-02', 'Present'),
(8, 4, '2024-10-01', 'Late'),
(9, 4, '2024-10-02', 'Present'),
(10, 5, '2024-10-01', 'Present');

-- Insert data into Payroll table
INSERT INTO Payroll (payroll_id, employee_id, payroll_date, basic_salary, allowances, deductions, net_salary) VALUES 
(1, 1, '2024-10-01', 70000.00, 5000.00, 2000.00, 73000.00),
(2, 2, '2024-10-01', 55000.00, 3000.00, 1500.00, 56500.00),
(3, 3, '2024-10-01', 80000.00, 6000.00, 3000.00, 83000.00),
(4, 4, '2024-10-01', 90000.00, 7000.00, 3500.00, 93500.00),
(5, 5, '2024-10-01', 95000.00, 8000.00, 4000.00, 99000.00);

-- Insert data into Deductions table
INSERT INTO Deductions (deduction_id, employee_id, deduction_type, deduction_amount) VALUES 
(1, 1, 'Tax', 2000.00),
(2, 2, 'Health Insurance', 1500.00),
(3, 3, 'Retirement Plan', 3000.00),
(4, 4, 'Life Insurance', 3500.00),
(5, 5, 'Disability Insurance', 4000.00);

-- Insert data into Benefits table
INSERT INTO Benefits (benefit_id, employee_id, benefit_type, benefit_amount) VALUES 
(1, 1, 'Health Insurance', 5000.00),
(2, 2, 'Retirement Plan', 3000.00),
(3, 3, 'Life Insurance', 6000.00),
(4, 4, 'Disability Insurance', 7000.00),
(5, 5, 'Education Assistance', 8000.00);


INSERT INTO Orders (order_id, customer_id, order_date, total)
VALUES
  (1, 1, '2024-10-17', 1000.00),
  (2, 2, '2024-10-18', 2000.00),
  (3, 3, '2024-10-19', 3000.00),
  (4, 4, '2024-10-20', 1500.00),
  (5, 5, '2024-10-21', 500.00);

INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, price)
VALUES
  (1, 1, 1, 5, 100.00),
  (2, 1, 2, 3, 200.00),
  (3, 2, 3, 2, 300.00),
  (4, 4, 2, 4, 200.00),
  (5, 5, 3, 1, 100.00);

INSERT INTO Suppliers (supplier_id, supplier_name, email, phone, address)
VALUES
  (1, 'Tech soft', 'techsoft@example.com', '123-456-7890', '123 Main St'),
  (2, 'Bosh Ind', 'boshind@example.com', '987-654-3210', '456 Elm St'),
  (3, 'Simson tech', 'simsontech@example.com', '555-123-4567', '789 Oak St');

INSERT INTO Inventory (inventory_id, product_id, quantity, location_id)
VALUES
  (1, 1, 100, 1),
  (2, 2, 200, 2),
  (3, 3, 300, 3);

INSERT INTO Purchase_Orders (purchase_order_id, supplier_id, order_date, total)
VALUES
  (1, 1, '2024-10-17', 1000.00),
  (2, 2, '2024-10-18', 2000.00),
  (3, 3, '2024-10-19', 3000.00),
  (4, 2, '2024-10-20', 1500.00),
  (5, 1, '2024-10-21', 500.00);

INSERT INTO Purchase_Order_Items (purchase_order_item_id, purchase_order_id, product_id, quantity, price)
VALUES
  (1, 1, 1, 10, 100.00),
  (2, 1, 2, 20, 200.00),
  (3, 2, 3, 30, 300.00),
  (4, 4, 2, 5, 200.00),
  (5, 5, 1, 5, 100.00);
  
SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
GROUP BY d.department_name;


SELECT j.job_title, AVG(e.salary) AS average_salary
FROM Employees e
JOIN Salary j ON e.job_id = j.job_id
GROUP BY j.job_title;


SELECT e.employee_id, e.first_name, e.last_name, e.hire_date
FROM Employees e
WHERE e.hire_date < DATE_SUB(CURRENT_DATE, INTERVAL 5 YEAR);

SELECT d.department_name, SUM(e.salary) AS total_salary
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
GROUP BY d.department_name;


SELECT e.employee_id, e.first_name, e.last_name, j.job_title
FROM Employees e
JOIN Salary j ON e.job_id = j.job_id
WHERE e.hire_date < DATE_SUB(CURRENT_DATE, INTERVAL 3 YEAR)
AND e.job_id NOT IN (SELECT job_id FROM Employees WHERE hire_date >= DATE_SUB(CURRENT_DATE, INTERVAL 3 YEAR));

SELECT d.department_name, e.employee_id, e.first_name, e.last_name, e.salary
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
ORDER BY d.department_name, e.salary DESC
LIMIT 3;

SELECT e.employee_id, e.first_name, e.last_name, COUNT(a.attendance_id) AS total_leaves
FROM Employees e
JOIN Attendance a ON e.employee_id = a.employee_id
WHERE a.attendance_status = 'Leave' AND a.attendance_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
GROUP BY e.employee_id, e.first_name, e.last_name
HAVING COUNT(a.attendance_id) > 2;


DELIMITER //
CREATE PROCEDURE GetTotalQuantityofproductinStock()
BEGIN
  SELECT p.product_name, SUM(i.quantity) AS total_quantity
  FROM Products p
  JOIN Inventory i ON p.product_id = i.product_id
  GROUP BY p.product_name;
END //
DELIMITER ;


DELIMITER //
CREATE PROCEDURE GetLowStockProducts()
BEGIN
  SELECT p.product_name, i.quantity
  FROM Products p
  JOIN Inventory i ON p.product_id = i.product_id
  WHERE i.quantity < 10;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetSuppliersByTotalValue(IN total_value DECIMAL(10, 2))
BEGIN
  SELECT s.supplier_name, SUM(po.total) AS total_value
  FROM Suppliers s
  JOIN Purchase_Orders po ON s.supplier_id = po.supplier_id
  GROUP BY s.supplier_name
  HAVING SUM(po.total) > total_value;
END //
DELIMITER ;


DELIMITER //
CREATE PROCEDURE GetOrderedProducts(IN customer_id INT)
BEGIN
  SELECT p.product_name, oi.quantity
  FROM Customers c
  JOIN Orders o ON c.customer_id = o.customer_id
  JOIN Order_Items oi ON o.order_id = oi.order_id
  JOIN Products p ON oi.product_id = p.product_id
  WHERE c.customer_id = customer_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetTotalValueofproductInStock()
BEGIN
  SELECT p.product_name, SUM(i.quantity * p.price) AS total_value
  FROM Products p
  JOIN Inventory i ON p.product_id = i.product_id
  GROUP BY p.product_name;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetOutOfStockProducts()
BEGIN
  SELECT p.product_name
  FROM Products p
  JOIN Inventory i ON p.product_id = i.product_id
  WHERE i.quantity = 0;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetInventoryByLocation(IN location_id INT)
BEGIN
  SELECT p.product_name, i.quantity
  FROM Products p
  JOIN Inventory i ON p.product_id = i.product_id
  WHERE i.location_id = location_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetEmployeeDetails(IN employee_id INT)
BEGIN
  SELECT e.employee_id, e.first_name, e.last_name, d.department_name, j.job_title
  FROM Employees e
  JOIN Departments d ON e.department_id = d.department_id
  JOIN Salary j ON e.job_id = j.job_id
  WHERE e.employee_id = employee_id;
END //
DELIMITER ;

call GetTotalQuantityofproductinStock();
call GetSuppliersByTotalValue(1000);
call GetLowStockProducts();
call GetOrderedProducts(1);
call GetTotalValueofproductInStock();
call GetOutOfStockProducts();
call GetInventoryByLocation(3);
call GetEmployeeDetails(5);

