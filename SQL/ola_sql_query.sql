-- =========================================================
-- OLA RIDE BOOKINGS DATA ANALYSIS - SQL QUERIES
-- =========================================================

CREATE DATABASE IF NOT EXISTS ola;
USE ola;

-- Initial data check
SELECT COUNT(*) FROM bookings;
SELECT * FROM bookings LIMIT 10;

-- =========================================================
-- 1. Retrieve all successful bookings
-- =========================================================
CREATE OR REPLACE VIEW successful_bookings AS
SELECT * 
FROM bookings 
WHERE booking_status = 'Success';

SELECT * FROM successful_bookings;

-- =========================================================
-- 2. Find the average ride distance for each vehicle type
-- =========================================================
CREATE OR REPLACE VIEW avg_veh_type AS
SELECT Vehicle_Type, AVG(Ride_Distance) AS avg_distance 
FROM bookings 
GROUP BY Vehicle_Type;

SELECT * FROM avg_veh_type;

-- =========================================================
-- 3. Get the total number of cancelled rides by customers
-- =========================================================
CREATE OR REPLACE VIEW cancelled_rides AS
SELECT COUNT(*) AS total_no_of_cancelled_rides 
FROM bookings 
WHERE Booking_Status = 'Canceled by Customer';

SELECT * FROM cancelled_rides;

-- =========================================================
-- 4. List the top 5 customers who booked the highest number of rides
-- =========================================================
CREATE OR REPLACE VIEW highest_no_rides AS 
SELECT Customer_ID, COUNT(Booking_ID) AS total_rides 
FROM bookings
GROUP BY Customer_ID 
ORDER BY total_rides DESC 
LIMIT 5;

SELECT * FROM highest_no_rides;

-- =========================================================
-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues
-- =========================================================
CREATE OR REPLACE VIEW Canceled_Rides_by_Driver_View AS
SELECT COUNT(*) AS canceled_by_driver 
FROM Bookings 
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';

SELECT * FROM Canceled_Rides_by_Driver_View;

-- =========================================================
-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings
-- =========================================================
CREATE OR REPLACE VIEW max_min_driver_rating AS 
SELECT MAX(Driver_Ratings) AS Max_Driver_Rating, MIN(Driver_Ratings) AS Min_Driver_rating 
FROM bookings 
WHERE Vehicle_Type = 'Prime Sedan';

SELECT * FROM max_min_driver_rating;

-- =========================================================
-- 7. Retrieve all rides where payment was made using UPI
-- =========================================================
CREATE OR REPLACE VIEW pay_upi AS
SELECT * 
FROM bookings 
WHERE Payment_Method = 'UPI'; 

SELECT * FROM pay_upi;

-- =========================================================
-- 8. Find the Average Customer Rating per vehicle type
-- =========================================================
CREATE OR REPLACE VIEW Customer_rating AS 
SELECT Vehicle_type, AVG(Customer_Rating) AS avg_customer_rating 
FROM bookings 
GROUP BY Vehicle_Type;

SELECT * FROM Customer_rating;

-- =========================================================
-- 9. Calculate the total booking value of rides completed successfully
-- =========================================================
CREATE OR REPLACE VIEW total_booking_status AS
SELECT SUM(Booking_Value) AS total_booking 
FROM bookings 
WHERE Booking_Status = 'Success';

SELECT * FROM total_booking_status;

-- =========================================================
-- 10. List all incomplete rides along with the reason
-- =========================================================
CREATE OR REPLACE VIEW Incomplete_Rides_View AS 
SELECT Booking_ID, Incomplete_Rides_Reason 
FROM bookings 
WHERE Incomplete_Rides = 'Yes';

SELECT * FROM Incomplete_Rides_View;