/*
    SajiloYatra Database
    File: 01_create_tables.sql

    Purpose:
    Creates the main tables required for the
    intercity bus booking system.
*/

-- 1: Create Statement for Passenger Table --
CREATE TABLE passenger(
passenger_id NUMBER(10) PRIMARY KEY,
full_name VARCHAR2(100) NOT NULL,
contact_number VARCHAR2(10) NOT NULL,
email VARCHAR2(80) NOT NULL,
luggage_requirement VARCHAR2(50) NULL
);

--2: Create Statement for Payment Table --
CREATE TABLE payment (
payment_id NUMBER(10) PRIMARY KEY,
amount NUMBER(8,2) NOT NULL,
payment_date DATE NOT NULL,
payment_method VARCHAR2(30) NOT NULL,
payment_status VARCHAR2(30) NOT NULL
);

-- 3: Create Statement for Ticket Table --
CREATE TABLE ticket (
ticket_id NUMBER(10) PRIMARY KEY,
ticket_fare NUMBER(8,2) NOT NULL,
issued_date DATE NOT NULL,
seat_number VARCHAR2(5) NOT NULL,
payment_id NUMBER(10),
CONSTRAINT fk_ticket_payment FOREIGN KEY (payment_id)
REFERENCES payment(payment_id)
);

-- 4: Create Statement for Route Table --
CREATE TABLE Route (
Route_id NUMBER(10) PRIMARY KEY,
Route_Name VARCHAR2(15) NOT NULL,
Starting_place VARCHAR2(100) NOT NULL,
Ending_place VARCHAR2(100) NOT NULL,
Distance VARCHAR2(20) NOT NULL
);

-- 5: Create Statement for Trip Table --
CREATE TABLE trip (
trip_id VARCHAR2(15) PRIMARY KEY,
arrival_time VARCHAR2(10) NOT NULL,
departure_time VARCHAR2(10) NOT NULL,
trip_date DATE NOT NULL,
duration VARCHAR2(10) NOT NULL,
route_id NUMBER(10),
CONSTRAINT fk_trip_route FOREIGN KEY (route_id)
REFERENCES route(route_id)
);

-- 6: Create Statement for Bus Table --
CREATE TABLE bus (
bus_no VARCHAR2(20) PRIMARY KEY,
seats_availability NUMBER(3) NOT NULL,
bus_status VARCHAR2(100) NOT NULL,
bus_availability VARCHAR2(100) NOT NULL,
schedule_info VARCHAR2(100) NOT NULL
);


-- 7: Create Statement for Staff Table --
CREATE TABLE staff (
staff_id NUMBER(10) PRIMARY KEY,
staff_name VARCHAR2(100) NOT NULL,
staff_type VARCHAR2(30) NOT NULL,
contact VARCHAR2(30) NOT NULL,
email VARCHAR2(80) NOT NULL,
address VARCHAR2(100) NOT NULL
);



-- 8: Create Statement for Booking Table --
CREATE TABLE booking (
booking_id NUMBER(10) PRIMARY KEY,
booking_date DATE NOT NULL,
booking_status VARCHAR2(40) NOT NULL,
booking_type VARCHAR2(40) NOT NULL,
ticket_id NUMBER(10),
trip_id VARCHAR2(15),
CONSTRAINT fk_booking_ticket FOREIGN KEY (ticket_id)
REFERENCES ticket(ticket_id),
CONSTRAINT fk_booking_trip FOREIGN KEY (trip_id)
REFERENCES trip(trip_id)
);


-- 9: Create Statement for passenger_booking (bridge) Table --
CREATE TABLE passenger_booking (
passenger_id NUMBER(10),
booking_id NUMBER(10),
CONSTRAINT fk_pb_passenger FOREIGN KEY (passenger_id)
REFERENCES passenger(passenger_id),
CONSTRAINT fk_pb_booking FOREIGN KEY (booking_id)
REFERENCES booking(booking_id)
);


-- 10: Create Statement for Passenger_booking_bus (bridge) Table--
CREATE TABLE passenger_booking_bus (
passenger_id NUMBER(10),
booking_id NUMBER(10),
bus_no VARCHAR2(20),
CONSTRAINT fk_pbb_passenger FOREIGN KEY (passenger_id)
REFERENCES passenger(passenger_id),
CONSTRAINT fk_pbb_booking FOREIGN KEY (booking_id)
REFERENCES booking(booking_id),
CONSTRAINT fk_pbb_bus FOREIGN KEY (bus_no)
REFERENCES bus(bus_no)
);


-- 11: Create Statement for Passenger_booking_bus_staff (bridge) Table --
CREATE TABLE passenger_booking_bus_staff (
passenger_id NUMBER(10),
booking_id NUMBER(10),
bus_no VARCHAR2(20),
staff_id NUMBER(10),
CONSTRAINT fk_pbbs_passenger FOREIGN KEY (passenger_id)
REFERENCES passenger(passenger_id),
CONSTRAINT fk_pbbs_booking FOREIGN KEY (booking_id)
REFERENCES booking(booking_id),
CONSTRAINT fk_pbbs_bus FOREIGN KEY (bus_no)
REFERENCES bus(bus_no),
CONSTRAINT fk_pbbs_staff FOREIGN KEY (staff_id)
REFERENCES staff(staff_id)
);
