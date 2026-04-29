CREATE DATABASE HOTEL;
USE HOTEL;

CREATE TABLE Hotel(
	HotelNo INT PRIMARY KEY,
	Name VARCHAR(50),
    City VARCHAR(15)
);

CREATE TABLE Room(
	RoomNo INT,
    Type VARCHAR(12),
    Price INT,
    HotelNo INT,
    primary key(RoomNo, HotelNo),
    FOREIGN KEY(HotelNo) references Hotel(HotelNo)
);

CREATE TABLE Booking(
	HotelNo INT,
    GuestNo INT,
    DateFrom DATE,
    DateTo DATE,
    RoomNo INT,
	FOREIGN KEY(GuestNo) references Guest(GuestNo),
    FOREIGN KEY(HotelNo) references Hotel(HotelNo),
    foreign key(RoomNo,HotelNo) references Room(RoomNo,HotelNo)
);

CREATE TABLE Guest(
	GuestNo INT primary KEY,
    GuestName VARCHAR(50),
    GuestAddress VARCHAR(50)
);

INSERT INTO Hotel VALUES
(1, 'Grosvenor Hotel', 'London'),
(2, 'Taj Palace', 'Mumbai'),
(3, 'Hilton', 'London');

INSERT INTO Room(RoomNo,HotelNo,Type,Price) VALUES
(101, 1, 'Single', 50),
(102, 1, 'Double', 80),
(201, 2, 'Single', 40),
(202, 2, 'Double', 70),
(301, 3, 'Family', 100);

INSERT INTO Guest VALUES
(1, 'Amit Sharma', 'Delhi'),
(2, 'Priya Mehta', 'Mumbai'),
(3, 'John Smith', 'London');

INSERT INTO Booking VALUES
(1, 1, '2024-08-01', '2024-08-05', 101),
(1, 2, '2024-08-02', NULL, 102),
(2, 3, '2024-08-03', '2024-08-06', 201);

SELECT * FROM Hotel;

SELECT COUNT(*) FROM HOTEL;

SELECT price,type FROM Room
WHERE HotelNo=1;

SELECT HotelNo,Count(*) AS NoOfRooms
FROM Room
GROUP BY HotelNo;

SELECT g.GuestName
FROM 
Guest as g
JOIN Booking as b
ON g.GuestNo=b.GuestNo
WHERE HotelNo=1
AND b.DateTo IS NULL;

SELECT *
FROM Room
WHERE (Type = 'Double' OR Type = 'Family')
AND Price < 80
ORDER BY Price ASC;

#All guests with bookings in August 
SELECT COUNT(DISTINCT GuestNo) AS NoOfGuests
FROM Booking
WHERE MONTH(DateFrom) = 8;

SELECT SUM(Price)
FROM 
booking as b
JOIN Room as r
ON b.RoomNo=r.RoomNo AND b.HotelNo=r.HotelNo
WHERE b.HotelNo=1;

#What is the most commonly booked room type for each hotel in London?
#Update the price of all rooms by 5%.

SELECT h.HotelNo, r.Type, COUNT(*) AS TotalBookings
FROM Booking b
JOIN Room r ON b.RoomNo = r.RoomNo AND b.HotelNo = r.HotelNo
JOIN Hotel h ON h.HotelNo = b.HotelNo
WHERE h.City = 'London'
GROUP BY h.HotelNo, r.Type
ORDER BY h.HotelNo, TotalBookings DESC;

# Not alter table it is just for changing Schema

UPDATE ROOM
SET PRICE= PRICE+(0.05*PRICE);

SELECT * FROM ROOM;

SET SQL_SAFE_UPDATES=0;














