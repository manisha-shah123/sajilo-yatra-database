/*
    SajiloYatra Database
    File: 03_queries.sql

    Purpose:
    Contains SQL queries used to retrieve,
    analyse, and generate useful information
    from the SajiloYatra database.
*/

/*
1. List all routes along with the total number of trips scheduled on each route. 
The query below was used to find all routes together with total number of scheduled trips. 
*/

SELECT r.route_id, r.route_name, r.starting_place, r.ending_place, 
COUNT(t.trip_id) AS total_trips 
FROM route r, Trip t 
WHERE r.Route_ID = t.Route_ID 
GROUP BY r.route_id, r.route_name, r.starting_place, r.ending_place; 

/*
2. List all trips departing from “Pokhara” with their departure time and assigned route 
name. 
The query below was used to find all Trips departing from ‘Pokhara’ along with departure time 
and routes assigned.
*/ 
SELECT t.trip_id, t.departure_time, r.route_id, r.route_name, r.starting_place 
FROM trip t, route r 
WHERE t.route_id = r.route_id 
AND r.starting_place = 'Pokhara';

/*
3. List the names of passengers whose names start with 'A', along with the total number of 
trips they have booked. 
The query below was used to find names of all passenger whose name initial is ‘A’. 
*/
SELECT p.full_name, 
COUNT(b.booking_id) AS total_trips 
FROM passenger p 
JOIN passenger_booking pb ON p.passenger_id = pb.passenger_id 
JOIN Booking b ON pb.booking_id = b.booking_id 
WHERE p.full_name LIKE 'A%' 
GROUP BY p.full_name;

/*
4. List all passengers who have booked more than 2 trips in December 2025. 
The query below was used to find passengers with more than 2 trips booked in Dec 2025. */

SELECT p.full_name, COUNT(b.Booking_id) AS Total_Booked_Trips 
FROM passenger p 
JOIN Passenger_Booking pb ON p.Passenger_id = pb.Passenger_id 
JOIN Booking b ON pb.Booking_id = b.Booking_id 
WHERE b.Booking_date BETWEEN DATE '2025-12-01' AND DATE '2025-12-31' 
GROUP BY p.full_name 
HAVING COUNT(b.Booking_id) > 2;

/*
5. List all tickets issued in January 2025 with passenger names, trip IDs, and payment status 
(‘Paid’ or ‘Unpaid’) 
The query below was used to find all tickets issued in Jan 2025. 
*/
SELECT p.full_name, b.trip_id, pay.payment_status, tk.issued_date 
FROM passenger p 
JOIN passenger_booking pb ON p.passenger_id = pb.passenger_id 
JOIN booking b ON pb.booking_id = b.booking_id 
JOIN ticket tk ON b.ticket_id = tk.ticket_id 
JOIN payment pay ON tk.payment_id = pay.payment_id 
WHERE tk.issued_date BETWEEN DATE '2025-01-01' AND DATE '2025-01-31';

/*
6. Find the trip with the latest departure time. 
The query below was used to identify trips with latest departure time. 
*/
SELECT * FROM trip 
WHERE departure_time = (SELECT MAX(departure_time) 
FROM trip);

/*
7. List the top three passengers who have booked the most trips. 
The query below lists top three passengers with most trips booked. 
*/
SELECT p.full_name, COUNT(b.booking_id) AS Total_Booked_Trips 
FROM passenger p 
JOIN passenger_Booking pb ON p.passenger_id = pb.passenger_id 
JOIN booking b ON pb.booking_id = b.booking_id 
GROUP BY p.full_name 
ORDER BY Total_Booked_Trips DESC; 

/* 
8. List all passengers who have made payments greater than the average payment amount, 
along with the total amount they have paid. 
The query below was used to filter passengers with payment greater than average payment 
amount. 
*/
SELECT p.full_name, SUM(pay.amount) AS total_paid 
FROM passenger p 
JOIN passenger_booking pb ON p.passenger_id = pb.passenger_id 
JOIN booking b ON pb.booking_id = b.booking_id 
JOIN ticket tk ON b.ticket_id = tk.ticket_id 
JOIN payment pay ON tk.payment_id = pay.payment_id 
GROUP BY p.full_name 
HAVING SUM(pay.amount) > 
(SELECT AVG(amount) FROM payment); 

/* 
9. Calculate total revenue generated per route along with the number of trips operated on 
each route. 
The query below was used to filter total revenue generated per route. 
*/
SELECT r.route_id, r.route_name, 
COUNT(DISTINCT t.trip_id) AS total_trips, 
SUM(pay.amount) AS total_revenue 
FROM route r 
JOIN trip t ON r.route_id = t.route_id 
JOIN booking b ON t.trip_id = b.trip_id 
JOIN ticket tk ON b.ticket_id = tk.ticket_id 
JOIN payment pay ON tk.payment_id = pay.payment_id 
GROUP BY r.route_id, r.route_name; 

/* 
10. List all trips where the number of booked tickets is less than 50% of the bus capacity. 
(Assume bus capacity is available in Bus table linked through Route.) 
The query below was used to identify all trips with number of booked tickets less than 50%. 
*/
SELECT b.trip_id, 
COUNT(pbb.booking_id) AS booked_tickets, bus.seats_availability 
FROM booking b 
JOIN passenger_booking_bus pbb ON b.booking_id = pbb.booking_id 
JOIN bus ON pbb.bus_no = bus.bus_no 
GROUP BY b.trip_id, bus.seats_availability 
HAVING COUNT(b.booking_id) < (bus.seats_availability / 2); 