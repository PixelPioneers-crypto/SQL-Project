create database Mahakumbh_Mela;
use Mahakumbh_Mela;
-- USER TABLE
CREATE TABLE User (
    User_ID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Mobile_Number BIGINT,
    Gender VARCHAR(15),
    Profile_Pic_URL VARCHAR(70),
    Preferred_Language VARCHAR(30)
);

-- VENDOR TABLE
CREATE TABLE Vendor (
    Vendor_ID VARCHAR(30) PRIMARY KEY,
    Vendor_Name VARCHAR(50)
);

-- BRAND TABLE
CREATE TABLE Brand (
    Brand_ID VARCHAR(35) PRIMARY KEY,
    Brand_Name VARCHAR(40),
    Description TEXT
);

-- PRODUCTS TABLE
CREATE TABLE Products (
    Product_ID VARCHAR(40) PRIMARY KEY,
    Product_Name VARCHAR(60),
    Product_Category VARCHAR(45),
    Vendor_ID VARCHAR(30),
    Brand_ID VARCHAR(35),
    FOREIGN KEY (Vendor_ID) REFERENCES Vendor(Vendor_ID),
    FOREIGN KEY (Brand_ID) REFERENCES Brand(Brand_ID)
);
desc Products;
-- PAYMENTS TABLE 
CREATE TABLE Payments (
    Payment_ID VARCHAR(35) PRIMARY KEY,
    Amount INT,
    Timestamp TIMESTAMP,
    User_ID VARCHAR(20),
    Vendor_ID VARCHAR(30),
    Payment_Method_Name VARCHAR(30), -- Store method name directly
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Vendor_ID) REFERENCES Vendor(Vendor_ID)
);

-- USER_PURCHASE_PRODUCTS TABLE
CREATE TABLE User_Purchase_Products (
    Purchase_ID VARCHAR(25) PRIMARY KEY,
    Quantity INT,
    Purchase_Timestamp TIMESTAMP,
    User_ID VARCHAR(20),
    Product_ID VARCHAR(40),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
desc User_Purchase_Products;
-- FEEDBACK TABLE
CREATE TABLE Feedback (
    Feedback_ID VARCHAR(25) PRIMARY KEY,
    Comment TEXT,
    Timestamp TIMESTAMP,
    Rating INT,
    User_ID VARCHAR(20),
    Vendor_ID VARCHAR(30),
    Product_ID VARCHAR(40),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Vendor_ID) REFERENCES Vendor(Vendor_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
desc Feedback;
INSERT INTO User (User_ID, Name, Age, Mobile_Number, Gender, Profile_Pic_URL, Preferred_Language) VALUES
('U001', 'Amit Sharma',    30, 9876543210, 'Male',   'img1.jpg', 'Hindi'),
('U002', 'Priya Singh',    27, 9876543211, 'Female', 'img2.jpg', 'English'),
('U003', 'Suresh Patel',   35, 9876543212, 'Male',   'img3.jpg', 'Gujarati'),
('U004', 'Nisha Kapoor',   25, 9876543213, 'Female', 'img4.jpg', 'Hindi'),
('U005', 'Rahul Verma',    28, 9876543214, 'Male',   'img5.jpg', 'English'),
('U006', 'Meena Joshi',    32, 9876543215, 'Female', 'img6.jpg', 'Marathi'),
('U007', 'Sanjay Das',     29, 9876543216, 'Male',   'img7.jpg', 'Bengali'),
('U008', 'Lata Kumari',    34, 9876543217, 'Female', 'img8.jpg', 'Hindi'),
('U009', 'Mohit Chawla',   26, 9876543218, 'Male',   'img9.jpg', 'Punjabi'),
('U010', 'Pooja Rathod',   31, 9876543219, 'Female', 'img10.jpg', 'Gujarati'),
('U011', 'Vivek Mehra',    24, 9876543220, 'Male',   'img11.jpg','English'),
('U012', 'Anjali Saini',   28, 9876543221, 'Female', 'img12.jpg','Hindi'),
('U013', 'Karan Malhotra', 30, 9876543222, 'Male',   'img13.jpg','Hindi'),
('U014', 'Rishi Roy',      33, 9876543223, 'Male',   'img14.jpg','Bengali'),
('U015', 'Swati Jain',     27, 9876543224, 'Female', 'img15.jpg','English');
select * from User;
INSERT INTO Vendor (Vendor_ID, Vendor_Name) VALUES
('V001', 'Shree Collections'),
('V002', 'Mela Bazaar'),
('V003', 'Divine Supplies'),
('V004', 'Aradhna Mart'),
('V005', 'Sanskriti Emporium'),
('V006', 'Prayag Traders'),
('V007', 'Kumbh Creations'),
('V008', 'Heritage Store'),
('V009', 'Aastha Enterprises'),
('V010', 'Ganga Traders'),
('V011', 'Namaste Mart'),
('V012', 'Sacred Essentials'),
('V013', 'Devotees Shop'),
('V014', 'Utsav Hub'),
('V015', 'Unity Stores');
select * from Vendor;
INSERT INTO Brand (Brand_ID, Brand_Name, Description) VALUES
('B001', 'Pavitra', 'Religious Garments'),
('B002', 'Amrit', 'Holy Water Containers'),
('B003', 'Surya', 'Natural Products'),
('B004', 'Aradhana', 'Prayer Essentials'),
('B005', 'Prarthana', 'Incense & Fragrances'),
('B006', 'Shakti', 'Festival Wear'),
('B007', 'Herbal Bliss', 'Herbal Medicines'),
('B008', 'Ujjala', 'Lighting Items'),
('B009', 'Mangal', 'Jewellery'),
('B010', 'Jeevan', 'Healthy Snacks'),
('B011', 'Divine', 'Spiritual Books'),
('B012', 'Rudra', 'Rudraksha Items'),
('B013', 'Aarogya', 'Wellness Products'),
('B014', 'Shubh', 'Eco-Friendly Bags'),
('B015', 'Sampoorna', 'Complete Puja Kits');
select * from Brand;
INSERT INTO Products 
(Product_ID, Product_Name, Product_Category, Vendor_ID, Brand_ID) VALUES
('PR001', 'Cotton Kurta',              'Apparel',        'V001', 'B001'),
('PR002', 'Copper Lotas',              'Utensils',       'V002', 'B002'),
('PR003', 'Herbal Shampoo',            'Personal Care',  'V003', 'B007'),
('PR004', 'Prayer Mat',                'Accessories',    'V004', 'B004'),
('PR005', 'Incense Sticks',            'Fragrance',      'V005', 'B005'),
('PR006', 'Festival Saree',            'Apparel',        'V006', 'B006'),
('PR007', 'LED Lamp',                  'Lighting',       'V007', 'B008'),
('PR008', 'Silver Pendant',            'Jewellery',      'V008', 'B009'),
('PR009', 'Millet Cookies',            'Snacks',         'V009', 'B010'),
('PR010', 'Hanuman Chalisa Book',      'Books',          'V010', 'B011'),
('PR011', 'Rudraksha Mala',            'Accessories',    'V011', 'B012'),
('PR012', 'Herbal Capsules',           'Wellness',       'V012', 'B013'),
('PR013', 'Eco Carry Bag',             'Utility',        'V013', 'B014'),
('PR014', 'Puja Samagri Kit',          'Kit',            'V014', 'B015'),
('PR015', 'Ashtadhatu Idol',           'Decor',          'V015', 'B001');
select * from Products;
INSERT INTO Payments
(Payment_ID, Amount, Timestamp, User_ID, Vendor_ID, Payment_Method_Name) VALUES
('PMT001',  500, '2025-02-01 10:05:00', 'U001', 'V001', 'UPI'),
('PMT002', 1200, '2025-02-01 11:12:00', 'U002', 'V002', 'Card'),
('PMT003',  900, '2025-02-02 14:20:00', 'U003', 'V003', 'Cash'),
('PMT004', 1100, '2025-02-02 15:07:00', 'U004', 'V004', 'UPI'),
('PMT005',  750, '2025-02-03 09:50:00', 'U005', 'V005', 'UPI'),
('PMT006',  850, '2025-02-03 10:10:00', 'U006', 'V006', 'Card'),
('PMT007',  600, '2025-02-04 12:30:00', 'U007', 'V007', 'Cash'),
('PMT008', 1050, '2025-02-04 13:20:00', 'U008', 'V008', 'Card'),
('PMT009',  950, '2025-02-05 08:55:00', 'U009', 'V009', 'UPI'),
('PMT010', 1300, '2025-02-05 09:42:00', 'U010', 'V010', 'Card'),
('PMT011',  950, '2025-02-06 10:14:00', 'U011', 'V011', 'Cash'),
('PMT012',  780, '2025-02-06 12:07:00', 'U012', 'V012', 'UPI'),
('PMT013', 1025, '2025-02-07 13:15:00', 'U013', 'V013', 'Card'),
('PMT014',  650, '2025-02-07 14:44:00', 'U014', 'V014', 'Cash'),
('PMT015', 1280, '2025-02-08 16:30:00', 'U015', 'V015', 'UPI');
select * from Payments;
INSERT INTO User_Purchase_Products 
(Purchase_ID, Quantity, Purchase_Timestamp, User_ID, Product_ID) VALUES
('PUR001', 2, '2025-02-01 10:20:00', 'U001', 'PR001'),
('PUR002', 1, '2025-02-01 11:15:00', 'U002', 'PR002'),
('PUR003', 3, '2025-02-02 14:25:00', 'U003', 'PR003'),
('PUR004', 2, '2025-02-02 15:10:00', 'U004', 'PR004'),
('PUR005', 4, '2025-02-03 09:55:00', 'U005', 'PR005'),
('PUR006', 1, '2025-02-03 10:15:00', 'U006', 'PR006'),
('PUR007', 5, '2025-02-04 12:35:00', 'U007', 'PR007'),
('PUR008', 2, '2025-02-04 13:25:00', 'U008', 'PR008'),
('PUR009', 1, '2025-02-05 09:00:00', 'U009', 'PR009'),
('PUR010', 2, '2025-02-05 09:45:00', 'U010', 'PR010'),
('PUR011', 3, '2025-02-06 10:19:00', 'U011', 'PR011'),
('PUR012', 2, '2025-02-06 12:12:00', 'U012', 'PR012'),
('PUR013', 1, '2025-02-07 13:20:00', 'U013', 'PR013'),
('PUR014', 2, '2025-02-07 14:49:00', 'U014', 'PR014'),
('PUR015', 1, '2025-02-08 16:35:00', 'U015', 'PR015');
select * from User_Purchase_Products;
INSERT INTO Feedback
(Feedback_ID, Comment, Timestamp, Rating, User_ID, Vendor_ID, Product_ID) VALUES
('FB001', 'Very good quality!',      '2025-02-01 11:00:00', 5, 'U001', 'V001', 'PR001'),
('FB002', 'Nice finish. Loved it!',  '2025-02-01 12:00:00', 4, 'U002', 'V002', 'PR002'),
('FB003', 'Worth the price.',        '2025-02-02 16:00:00', 5, 'U003', 'V003', 'PR003'),
('FB004', 'Comfortable and neat.',   '2025-02-02 17:00:00', 4, 'U004', 'V004', 'PR004'),
('FB005', 'Awesome fragrance!',      '2025-02-03 10:00:00', 5, 'U005', 'V005', 'PR005'),
('FB006', 'Loved the saree.',        '2025-02-03 11:00:00', 4, 'U006', 'V006', 'PR006'),
('FB007', 'Bright LED lamp.',        '2025-02-04 13:00:00', 5, 'U007', 'V007', 'PR007'),
('FB008', 'Beautiful design.',       '2025-02-04 14:00:00', 5, 'U008', 'V008', 'PR008'),
('FB009', 'Healthy and tasty.',      '2025-02-05 10:00:00', 4, 'U009', 'V009', 'PR009'),
('FB010', 'Great book!',             '2025-02-05 11:00:00', 5, 'U010', 'V010', 'PR010'),
('FB011', 'Genuine Rudraksha.',      '2025-02-06 11:00:00', 5, 'U011', 'V011', 'PR011'),
('FB012', 'Helpful medicine.',       '2025-02-06 13:00:00', 4, 'U012', 'V012', 'PR012'),
('FB013', 'Strong eco bag.',         '2025-02-07 14:00:00', 5, 'U013', 'V013', 'PR013'),
('FB014', 'Complete puja kit.',      '2025-02-07 15:00:00', 5, 'U014', 'V014', 'PR014'),
('FB015', 'Beautiful idol.',         '2025-02-08 17:00:00', 5, 'U015', 'V015', 'PR015');
select * from Feedback;
-- Subquery Questions
-- 1. Find the names of users who have given a rating of 5 in the Feedback table.
SELECT Name FROM User WHERE User_ID IN (
    SELECT User_ID
    FROM Feedback
    WHERE Rating = 5
);

-- 2. Find the name of the user who made the highest single payment, along with the amount.
SELECT u.Name, p.Amount FROM Payments p JOIN User u ON p.User_ID = u.User_ID WHERE p.Amount = (SELECT MAX(Amount) FROM Payments);

-- 3. Find products purchased by users whose preferred language is 'Hindi'.
SELECT Product_Name
FROM Products
WHERE Product_ID IN (
    SELECT Product_ID
    FROM User_Purchase_Products
    WHERE User_ID IN (
        SELECT User_ID
        FROM User
        WHERE Preferred_Language = 'Hindi'
    )
);

-- 4. Find vendors whose products were bought by 'Priya Singh'.
SELECT Vendor_Name
FROM Vendor
WHERE Vendor_ID IN (
    SELECT Vendor_ID
    FROM Products
    WHERE Product_ID IN (
        SELECT Product_ID
        FROM User_Purchase_Products
        WHERE User_ID = (
            SELECT User_ID
            FROM User
            WHERE Name = 'Priya Singh')));

-- 5. Show the Brand Name which appears in the most number of different product categories.
SELECT b.Brand_Name
FROM Brand b
WHERE b.Brand_ID = (
    SELECT Brand_ID
    FROM Products
    GROUP BY Brand_ID
    ORDER BY COUNT(DISTINCT Product_Category) DESC
    LIMIT 1
);

-- Joins Questions
-- 1. Show Purchase ID, User Name, Product Name, Vendor Name, and Timestamp for each purchase.
SELECT upp.Purchase_ID, u.Name AS User_Name, p.Product_Name, v.Vendor_Name, upp.Purchase_Timestamp
FROM User_Purchase_Products upp
JOIN User u ON upp.User_ID = u.User_ID
JOIN Products p  ON upp.Product_ID = p.Product_ID
JOIN Vendor v    ON p.Vendor_ID = v.Vendor_ID;

-- 2.Provide Payment ID, User Name, Vendor Name, Amount, and Payment Method.
SELECT p.Payment_ID, u.Name AS User_Name, v.Vendor_Name, p.Amount, p.Payment_Method_Name
FROM Payments p
JOIN User u   ON p.User_ID = u.User_ID
JOIN Vendor v ON p.Vendor_ID = v.Vendor_ID;

-- 3.Show all feedback with user names, vendor names, and product names.
SELECT f.Feedback_ID, u.Name, v.Vendor_Name, p.Product_Name, f.Comment, f.Rating
FROM Feedback f
JOIN User u ON f.User_ID = u.User_ID
JOIN Vendor v ON f.Vendor_ID = v.Vendor_ID
JOIN Products p ON f.Product_ID = p.Product_ID;

-- 4. List all products along with their brand name and vendor name.
SELECT p.Product_ID, p.Product_Name, b.Brand_Name, v.Vendor_Name
FROM Products p
JOIN Brand b ON p.Brand_ID = b.Brand_ID
JOIN Vendor v ON p.Vendor_ID = v.Vendor_ID;

-- 5. Show all users along with the total amount they have spent (only for users who have made payments).
SELECT u.Name, SUM(pay.Amount) AS Total_Spent
FROM User u
JOIN Payments pay ON u.User_ID = pay.User_ID
GROUP BY u.Name;
