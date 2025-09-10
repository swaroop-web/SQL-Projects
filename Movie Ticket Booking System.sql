-- Movies
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(30),
    duration INT -- in minutes
);

-- Theatres
CREATE TABLE Theatres (
    theatre_id INT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(50)
);

-- Shows
CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    theatre_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

-- Seats
CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    theatre_id INT,
    seat_number VARCHAR(10),
    is_booked BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

-- Users
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

-- Bookings
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    show_id INT,
    seat_id INT,
    booking_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

--SAMPLE DATA

-- Movies
INSERT INTO Movies VALUES
(1, 'RRR', 'Action', 180),
(2, 'Pushpa 2', 'Drama', 170),
(3, 'Salaar', 'Thriller', 160);

-- Theatres
INSERT INTO Theatres VALUES
(1, 'PVR Cinemas', 'Hyderabad'),
(2, 'INOX', 'Vizag'),
(3, 'Asian Theatres', 'Vijayawada');

-- Shows
INSERT INTO Shows VALUES
(1, 1, 1, '2025-09-12 18:00:00'),
(2, 2, 2, '2025-09-12 21:00:00'),
(3, 3, 3, '2025-09-13 19:30:00');

-- Seats
INSERT INTO Seats VALUES
(1, 1, 'A1', FALSE),
(2, 1, 'A2', TRUE),
(3, 2, 'B1', FALSE),
(4, 2, 'B2', TRUE),
(5, 3, 'C1', FALSE);

-- Users
INSERT INTO Users VALUES
(1, 'Swaroop', 'swaroop@example.com'),
(2, 'Bhagya', 'bhagya@example.com'),
(3, 'Teja', 'teja@example.com');

-- Bookings
INSERT INTO Bookings VALUES
(1, 1, 1, 2, '2025-09-10'),
(2, 2, 2, 4, '2025-09-10');


--QUERIES

-- 1. Find fully booked shows
SELECT s.show_id, m.title, t.name
FROM Shows s
JOIN Movies m ON s.movie_id = m.movie_id
JOIN Theatres t ON s.theatre_id = t.theatre_id
WHERE NOT EXISTS (
    SELECT 1 FROM Seats st
    WHERE st.theatre_id = s.theatre_id AND st.is_booked = FALSE
);

-- 2. Revenue per movie
SELECT m.title, COUNT(b.booking_id) * 150 AS revenue
FROM Movies m
JOIN Shows s ON m.movie_id = s.movie_id
JOIN Bookings b ON s.show_id = b.show_id
GROUP BY m.title;

-- 3. List available seats for a given show
SELECT st.seat_number
FROM Seats st
JOIN Shows s ON st.theatre_id = s.theatre_id
WHERE s.show_id = 1 AND st.is_booked = FALSE;
