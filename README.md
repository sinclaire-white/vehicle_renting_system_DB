# Vehicle Rental System - Database Management Project

## Project Overview
This project is a comprehensive database management system for a vehicle rental business. It manages users, vehicles, and bookings with proper relational database design principles, enforcing data integrity through primary keys, foreign keys, and constraints.

## Database Schema

### Tables Description

#### 1. Users Table
Stores information about customers and administrators who use the rental system.

**Columns:**
- `user_id` (Primary Key): Unique identifier for each user
- `name`: Full name of the user
- `email`: User's email address (must be unique)
- `password`: User's password for authentication
- `phone_number`: Contact number
- `role`: User type (Admin or Customer)

**Constraints:**
- Email must be unique (no duplicate accounts)
- Role must be either 'Admin' or 'Customer'

#### 2. Vehicles Table
Contains details about all vehicles available in the rental fleet.

**Columns:**
- `vehicle_id` (Primary Key): Unique identifier for each vehicle
- `vehicle_name`: Name/brand of the vehicle
- `type`: Category of vehicle (car, bike, or truck)
- `model`: Model year of the vehicle
- `registration_number`: Vehicle registration plate (must be unique)
- `price_per_day`: Daily rental cost
- `availability_status`: Current status (available, rented, or maintenance)

**Constraints:**
- Registration number must be unique
- Type must be 'car', 'bike', or 'truck'
- Availability status must be 'available', 'rented', or 'maintenance'

#### 3. Bookings Table
Records all vehicle rental bookings made by customers.

**Columns:**
- `booking_id` (Primary Key): Unique identifier for each booking
- `user_id` (Foreign Key): References the user who made the booking
- `vehicle_id` (Foreign Key): References the vehicle being booked
- `start_date`: Rental start date
- `end_date`: Rental end date
- `booking_status`: Current status (pending, confirmed, completed, or cancelled)
- `total_cost`: Total rental cost for the booking period

**Constraints:**
- `user_id` references Users table
- `vehicle_id` references Vehicles table
- End date must be greater than or equal to start date
- Booking status must be 'pending', 'confirmed', 'completed', or 'cancelled'

## Entity Relationships

### Database Design (ERD)
The system follows a relational database model with the following relationships:

1. **Users → Bookings** (One-to-Many)
   - One user can make multiple bookings
   - Each booking belongs to exactly one user

2. **Vehicles → Bookings** (One-to-Many)
   - One vehicle can have multiple bookings over time
   - Each booking is for exactly one vehicle

3. **Bookings** (Junction/Transaction Table)
   - Links Users and Vehicles together
   - Captures booking-specific information (dates, status, cost)

## SQL Queries Explanation

### Query 1: JOIN - Retrieve Booking Information with Customer and Vehicle Names
**Purpose:** Display complete booking details along with customer names and vehicle names by joining three tables.

**Concepts Used:** 
- INNER JOIN
- Table aliases
- Multiple table joins

**Business Use Case:** 
This query is useful for generating booking reports, displaying reservation details to administrators, or showing customers their booking history with readable information instead of just IDs.

---

### Query 2: EXISTS - Find Vehicles That Have Never Been Booked
**Purpose:** Identify vehicles in the fleet that have not been rented out yet.

**Concepts Used:**
- NOT EXISTS subquery
- Correlated subquery

**Business Use Case:**
Helps management identify underutilized vehicles, potentially indicating issues with pricing, marketing, or vehicle condition. These vehicles might need promotional offers or should be evaluated for removal from the fleet.

---

### Query 3: WHERE - Retrieve All Available Cars
**Purpose:** Filter and display only cars that are currently available for rent.

**Concepts Used:**
- WHERE clause with multiple conditions
- AND logical operator

**Business Use Case:**
Essential for showing customers what vehicles they can rent right now. This query would power the "available cars" section of a rental website or help staff quickly find vehicles for walk-in customers.

---

### Query 4: GROUP BY and HAVING - Vehicles with More Than 2 Bookings
**Purpose:** Identify the most popular vehicles by counting total bookings and filtering those with high demand.

**Concepts Used:**
- GROUP BY for aggregation
- COUNT aggregate function
- HAVING clause for filtering grouped results
- INNER JOIN

**Business Use Case:**
Helps identify high-demand vehicles for business intelligence. Management can use this to:
- Purchase more vehicles of popular types
- Adjust pricing for in-demand vehicles
- Ensure popular vehicles are well-maintained
- Plan fleet expansion strategy

## Setup Instructions

### Prerequisites
- PostgreSQL installed
- Database client (Beekeeper Studio, pgAdmin, or psql)

### Installation Steps

1. **Create a new database:**
```sql
   CREATE DATABASE vehicle_rental_db;
```

2. **Connect to the database:**
```bash
   psql -d vehicle_rental_db
```

3. **Run the SQL script:**
   - Execute `queries.sql` file in your database client
   - Or copy-paste the contents into your SQL editor

4. **Verify installation:**
```sql
   SELECT * FROM Users;
   SELECT * FROM Vehicles;
   SELECT * FROM Bookings;
```

## Sample Data
The database includes sample data for testing:
- **5 Users** (4 Customers and 1 Admin)
- **7 Vehicles** (3 cars, 2 bikes, 2 trucks)
- **6 Bookings** (various statuses and date ranges)

## Technologies Used
- **Database:** PostgreSQL
- **Query Language:** SQL
- **Development Tool:** Beekeeper Studio

## Key Features
✅ Relational database design with proper normalization  
✅ Foreign key constraints for data integrity  
✅ Check constraints for data validation  
✅ Unique constraints to prevent duplicates  
✅ Date validation (end date >= start date)  
✅ Comprehensive sample data for testing  
✅ Complex queries demonstrating various SQL concepts  

## Future Enhancements
- Auto-calculation of total_cost using triggers
- Payment tracking system
- Vehicle maintenance history
- Customer review and rating system
- Late fee calculation
- Vehicle insurance tracking

## Author
**Your Name**  
Database Management Systems Project  
[Your Institution Name]

## License
This project is created for educational purposes.

---

*Last Updated: December 2024*
