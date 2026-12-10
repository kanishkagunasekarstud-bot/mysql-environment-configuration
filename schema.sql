
CREATE DATABASE IF NOT EXISTS internship_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE internship_db;

-- Books table
CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    available_copies INT DEFAULT 1
);

-- Members table
CREATE TABLE IF NOT EXISTS members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    joined_date DATE
);

-- Borrowings table
CREATE TABLE IF NOT EXISTS borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'Borrowed',
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- Sample books
INSERT INTO books
(title, author, category, available_copies)
VALUES
('Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 5),
('The Alchemist', 'Paulo Coelho', 'Fiction', 3),
('Atomic Habits', 'James Clear', 'Self Help', 4),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 2),
('Ikigai', 'Hector Garcia', 'Self Help', 6);

-- Sample members
INSERT INTO members
(name, email, phone, joined_date)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210', '2026-01-10'),
('Priya Sharma', 'priya@gmail.com', '9876543211', '2026-01-12'),
('Rahul Kumar', 'rahul@gmail.com', '9876543212', '2026-01-15'),
('Sneha Devi', 'sneha@gmail.com', '9876543213', '2026-01-18'),
('Karthik Raj', 'karthik@gmail.com', '9876543214', '2026-01-20');

-- Sample borrowings
INSERT INTO borrowings
(book_id, member_id, borrow_date, return_date, status)
VALUES
(1, 1, '2026-02-01', NULL, 'Borrowed'),
(2, 2, '2026-02-03', '2026-02-10', 'Returned'),
(3, 3, '2026-02-05', NULL, 'Borrowed'),
(4, 4, '2026-02-07', '2026-02-14', 'Returned'),
(5, 5, '2026-02-09', NULL, 'Borrowed');
