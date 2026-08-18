/*
    SajiloYatra Database
    File: 02_insert_data.sql

    Purpose:
    Five Inserts sample data into the SajiloYatra
    database tables for testing and demonstration.
*/


-- 01: Insert queries for Passenger table --
INSERT INTO passenger 
VALUES (401, 'Manisha Shah', '9811111111', 'manisha@gmail.com', 'Medium');

INSERT INTO passenger 
VALUES (402, 'Rita Thapa', '9822222222', 'rita@gmail.com', 'Small');

INSERT INTO passenger 
VALUES (403, 'Sita Rai', '9833333333', 'sita@gmail.com', 'Large');

INSERT INTO passenger 
VALUES (404, 'Gita Lama', '9844444444', 'gita@gmail.com', 'Medium');

INSERT INTO passenger 
VALUES (405, 'Anil KC', '9855555555', 'anil@gmail.com', 'Small');


-- 02: Insert queries for payment table --
INSERT ALL
INTO payment (payment_id, amount, payment_date, payment_method, payment_status)
VALUES (101,1200,DATE '2025-01-01','Online','Paid')
INTO payment (payment_id, amount, payment_date, payment_method, payment_status)
VALUES (102,1500,DATE '2025-01-02','Cash','Paid')
INTO payment (payment_id, amount, payment_date, payment_method, payment_status)
VALUES (103,1800,DATE '2025-01-03','Online','Unpaid')
INTO payment (payment_id, amount, payment_date, payment_method, payment_status)
VALUES (104,2000,DATE '2025-01-04','Card','Paid')
INTO payment (payment_id, amount, payment_date, payment_method, payment_status)
VALUES (105,1700,DATE '2025-04-05','Online','Paid')
SELECT * FROM dual;


-- 03: Insert queries for route tbable --
INSERT ALL
INTO route (route_id, route_name, starting_place, ending_place, distance)
VALUES (301,'R1','Kathmandu','Pokhara','200km')
INTO route (route_id, route_name, starting_place, ending_place, distance)
VALUES (302,'R2','Kathmandu','Chitwan','150km')
INTO route (route_id, route_name, starting_place, ending_place, distance)
VALUES (303,'R3','Pokhara','Butwal','120km')
INTO route (route_id, route_name, starting_place, ending_place, distance)
VALUES (304,'R4','Kathmandu','Biratnagar','350km')
INTO route (route_id, route_name, starting_place, ending_place, distance)
VALUES (305,'R5','Butwal','Nepalgunj','180km')
SELECT *FROM dual;

-- 04: Insert Queries for trip table --
INSERT ALL
INTO trip (trip_id, arrival_time, departure_time, trip_date, duration, route_id)
VALUES ('T1','4:00AM','10:00AM',DATE '2025-01-02','6H',301)
INTO trip (trip_id, arrival_time, departure_time, trip_date, duration, route_id)
VALUES ('T2','4:00PM','9:00PM',DATE '2025-01-02','5H',302)
INTO trip (trip_id, arrival_time, departure_time, trip_date, duration, route_id)
VALUES ('T3','10:00AM','2:00PM',DATE '2025-01-03','4H',303)
INTO trip (trip_id, arrival_time, departure_time, trip_date, duration, route_id)
VALUES ('T4','11:00AM','7:00PM',DATE '2025-01-04','8H',304)
INTO trip (trip_id, arrival_time, departure_time, trip_date, duration, route_id)
VALUES ('T5','4:00AM','10:00AM',DATE '2025-04-06','6H',305)
SELECT*FROM dual;

-- 05: Insert queries for ticket table --
INSERT ALL
INTO ticket (ticket_id, ticket_fare, issued_date, seat_number, payment_id)
VALUES (201,1200,DATE '2025-01-01','A1',101)
INTO ticket (ticket_id, ticket_fare, issued_date, seat_number, payment_id)
VALUES (202,1500,DATE '2025-01-02','A2',102)
INTO ticket (ticket_id, ticket_fare, issued_date, seat_number, payment_id)
VALUES (203,1800,DATE '2025-01-03','B1',103)
INTO ticket (ticket_id, ticket_fare, issued_date, seat_number, payment_id)
VALUES (204,2000,DATE '2025-01-04','B2',104)
INTO ticket (ticket_id, ticket_fare, issued_date, seat_number, payment_id)
VALUES (205,1700,DATE '2025-04-05','C1',105)
SELECT *FROM dual;

-- 06: Insert Quereies for Booking table --
INSERT ALL
INTO booking (booking_id, booking_date, booking_status, booking_type, ticket_id, trip_id)
VALUES (301,DATE '2025-01-01','Confirmed','VIP',201,'T1')
INTO booking (booking_id, booking_date, booking_status, booking_type, ticket_id, trip_id)
VALUES (302,DATE '2025-01-02','Confirmed','VIP',202,'T2')
INTO booking (booking_id, booking_date, booking_status, booking_type, ticket_id, trip_id)
VALUES (303,DATE '2025-01-03','Pending','Premium',203,'T3')
INTO booking (booking_id, booking_date, booking_status, booking_type, ticket_id, trip_id)
VALUES (304,DATE '2025-01-04','Confirmed','Regular',204,'T4')
INTO booking (booking_id, booking_date, booking_status, booking_type, ticket_id, trip_id)
VALUES (305,DATE '2025-04-05','Confirmed','Regular',205,'T5')
SELECT *FROM dual;

-- 07: Insert queries for bus table --
INSERT ALL
INTO bus (bus_no, seats_availability, bus_status, bus_availability, schedule_info)
VALUES ('BA-101',40,'Good','Available','Morning')
INTO bus (bus_no, seats_availability, bus_status, bus_availability, schedule_info)
VALUES ('BA-102',45,'Good','Available','Morning')
INTO bus (bus_no, seats_availability, bus_status, bus_availability, schedule_info)
VALUES ('BA-103',35,'Maintenance','Unavailable','Evening')
INTO bus (bus_no, seats_availability, bus_status, bus_availability, schedule_info)
VALUES ('BA-104',50,'Good','Available','Night')
INTO bus (bus_no, seats_availability, bus_status, bus_availability, schedule_info)
VALUES ('BA-105',42,'Good','Available','Morning')
SELECT *FROM dual;

-- 08: Insert queries for staff table --
INSERT ALL
INTO staff (staff_id, staff_name, staff_type, contact, address, email)
VALUES (701,'Ram Bahadur','Driver','9811111111','Kathmandu','Ram@gmail.com')
INTO staff (staff_id, staff_name, staff_type, contact, address, email)
VALUES (702,'Shyam KC','Conductor','9822222222','Pokhara','shyan@gmail.com')
INTO staff (staff_id, staff_name, staff_type, contact, address, email)
VALUES (703,'Hari Thapa','Driver','9833333333','Chitwan','hari@gmail.com')
INTO staff (staff_id, staff_name, staff_type, contact, address, email)
VALUES (704,'Gita Rai','Helper','9844444444','Lalitpur','gita@gmail.com')
INTO staff (staff_id, staff_name, staff_type, contact, address, email)
VALUES (705,'Bimal Joshi','Conductor','9855555555','Butwal','bimal@gmail.com')
SELECT * FROM dual;


-- 09: Insert queries for Passenger_booking table --
INSERT ALL
INTO passenger_booking (passenger_id, booking_id) VALUES (401,301)
INTO passenger_booking (passenger_id, booking_id) VALUES (401,302)
INTO passenger_booking (passenger_id, booking_id) VALUES (401,303)
INTO passenger_booking (passenger_id, booking_id) VALUES (402,304)
INTO passenger_booking (passenger_id, booking_id) VALUES (403,305)
SELECT * FROM dual;

-- 10: Insert queires for Passenger_booking_bus table --
INSERT ALL
INTO passenger_booking_bus (passenger_id, booking_id, bus_no) VALUES (401,301,'BA-101')
INTO passenger_booking_bus (passenger_id, booking_id, bus_no) VALUES (401,302,'BA-102')
INTO passenger_booking_bus (passenger_id, booking_id, bus_no) VALUES (401,303,'BA-103')
INTO passenger_booking_bus (passenger_id, booking_id, bus_no) VALUES (402,304,'BA-104')
INTO passenger_booking_bus (passenger_id, booking_id, bus_no) VALUES (403,305,'BA-105')
SELECT * FROM dual;


-- 11: Insert queries for Passenger_booking_bus_staff table --
INSERT ALL
INTO passenger_booking_bus_staff (passenger_id, booking_id, bus_no, staff_id)
VALUES (401,301,'BA-101',701)
INTO passenger_booking_bus_staff (passenger_id, booking_id, bus_no, staff_id)
VALUES (401,302,'BA-102',702)
INTO passenger_booking_bus_staff (passenger_id, booking_id, bus_no, staff_id)
VALUES (401,303,'BA-103',703)
INTO passenger_booking_bus_staff (passenger_id, booking_id, bus_no, staff_id)
VALUES (402,304,'BA-104',704)
INTO passenger_booking_bus_staff (passenger_id, booking_id, bus_no, staff_id)
VALUES (403,305,'BA-105',705)
SELECT *FROM dual;