-- Create Users Table
CREATE TABLE Users (
  user_id SERIAL PRIMARY KEY,
  name varchar(100) NOT NULL,
  email varchar(100) UNIQUE NOT NULL,
  password varchar(255) NOT NULL,
  phone_number varchar(20) NOT NULL,
  role varchar(20) NOT NULL CHECK (role IN ('Admin', 'Customer'))
);

-- Create Vehicles Table
CREATE TABLE Vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  vehicle_name varchar(100) NOT NULL,
  type varchar(20) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
  model varchar(50) NOT NULL,
  registration_number varchar(50) UNIQUE NOT NULL,
  price_per_day decimal(10, 2) NOT NULL,
  availability_status varchar(20) NOT NULL CHECK (
    availability_status IN ('available', 'rented', 'maintenance')
  )
);

-- Create Bookings Table
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id integer NOT NULL REFERENCES users (user_id),
  vehicle_id integer NOT NULL REFERENCES vehicles (vehicle_id),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  booking_status varchar(20) CHECK (
    booking_status IN ('pending', 'confirmed', 'completed', 'cancelled')
  ) NOT NULL,
  total_cost decimal(10, 2),
  CONSTRAINT chk_valid_dates CHECK (end_date >= start_date)
);

-- Insert Users
INSERT INTO Users (name, email, password, phone_number, role) VALUES
('John Doe', 'john@example.com', 'password123', '01712345678', 'Customer'),
('Jane Smith', 'jane@example.com', 'password456', '01812345678', 'Customer'),
('Admin User', 'admin@example.com', 'admin123', '01912345678', 'Admin'),
('Alice Brown', 'alice@example.com', 'password789', '01612345678', 'Customer'),
('Bob Wilson', 'bob@example.com', 'password321', '01512345678', 'Customer');

-- Insert Vehicles
INSERT INTO Vehicles (vehicle_name, type, model, registration_number, price_per_day, availability_status) VALUES
('Toyota Corolla', 'car', '2022', 'DHK-1234', 3000.00, 'available'),
('Honda Civic', 'car', '2023', 'DHK-5678', 3500.00, 'rented'),
('Yamaha R15', 'bike', '2022', 'DHK-BIKE-001', 800.00, 'available'),
('Suzuki Gixxer', 'bike', '2023', 'DHK-BIKE-002', 900.00, 'available'),
('Tata Truck', 'truck', '2021', 'DHK-TRUCK-001', 5000.00, 'maintenance'),
('Mahindra Truck', 'truck', '2022', 'DHK-TRUCK-002', 5500.00, 'available'),
('Tesla Model 3', 'car', '2023', 'DHK-9999', 8000.00, 'available');

-- Insert Bookings
INSERT INTO Bookings (user_id, vehicle_id, start_date, end_date, booking_status, total_cost) VALUES
(1, 2, '2024-12-01', '2024-12-05', 'confirmed', 14000.00),
(2, 2, '2024-12-10', '2024-12-15', 'completed', 17500.00),
(1, 3, '2024-12-20', '2024-12-22', 'confirmed', 1600.00),
(4, 2, '2024-12-25', '2024-12-28', 'pending', 10500.00),
(5, 6, '2024-11-01', '2024-11-05', 'completed', 27500.00),
(2, 4, '2024-12-15', '2024-12-17', 'confirmed', 1800.00);


-- Query 1: JOIN - Booking Information with Customer and Vehicle Names
SELECT 
    b.booking_id,
    u.name AS customer_name,
    v.vehicle_name,
    b.start_date,
    b.end_date,
    b.booking_status,
    b.total_cost
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id;

-- Query 2: EXISTS - Vehicles That Have Never Been Booked
SELECT *
FROM Vehicles v
WHERE NOT EXISTS (
    SELECT 1 
    FROM Bookings b 
    WHERE b.vehicle_id = v.vehicle_id
);

-- Query 3: WHERE - All Available Vehicles of Specific Type (Cars)
SELECT *
FROM Vehicles v
WHERE v.type = 'car' AND v.availability_status = 'available';

-- Query 4: GROUP BY and HAVING - Vehicles with More Than 2 Bookings
SELECT 
    v.vehicle_id,
    v.vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM Vehicles v
INNER JOIN Bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY v.vehicle_id, v.vehicle_name
HAVING COUNT(b.booking_id) > 2;
