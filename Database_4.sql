CREATE TABLE Stores (
    store_id SERIAL PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    manager_name VARCHAR(50),
    established_date DATE
);

INSERT INTO Stores (city, manager_name, established_date) VALUES
('Bangalore', 'Vivek S.', '2019-05-10'),
('Mumbai', 'Pooja K.', '2018-08-25'),
('Delhi', 'Amit R.', '2020-01-01');

SELECT * FROM Stores;

CREATE TABLE Products (
    product_sku SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(8, 2) NOT NULL CHECK (price > 0),
    store_id INT NOT NULL,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);

INSERT INTO Products (product_name, category, price, store_id) VALUES
('Air Flex Pro Lens', 'Contact Lenses', 1200.00, 1),   
('Titanium Aviator', 'Eyeglasses', 4999.00, 3),     
('Blue Cut Specs', 'Eyeglasses', 2499.00, 2),         
('Polarized Wayfarer', 'Sunglasses', 3500.00, 1),      
('Daily Disposable Pack', 'Contact Lenses', 850.00, 2),
('Kids Flexi-Frame', 'Eyeglasses', 1899.00, 3),        
('Sport Goggles X2', 'Sunglasses', 4200.00, 1);        

SELECT * FROM Products;

SELECT
    P.product_name,
    P.category,
    P.price,
    S.city AS Stocking_City,
    S.manager_name AS Store_Manager
FROM Products AS P
INNER JOIN Stores AS S
ON P.store_id = S.store_id;