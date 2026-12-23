
-- LIBRARY MANAGEMENT SYSTEM
-- Database: MySQL

CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

-- 1. BOOKS TABLE
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT DEFAULT 0
);

-- 2. MEMBERS TABLE
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE
);

-- 3. ISSUE BOOKS TABLE
CREATE TABLE issue_books (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 4. INSERT BOOKS
INSERT INTO books
(book_name, author, category, price, quantity)
VALUES
('Python Programming', 'John Smith', 'Programming', 500, 5),
('Java Programming', 'James Gosling', 'Programming', 600, 3),
('HTML and CSS', 'Jon Duckett', 'Web Development', 350, 6),
('MySQL Database', 'Raghu Ramakrishnan', 'Database', 450, 4),
('Django Development', 'William Vincent', 'Programming', 550, 5);

-- 5. INSERT MEMBERS
INSERT INTO members
(member_name, email, phone, join_date)
VALUES
('Sai', 'sai@gmail.com', '9876543210', '2026-12-01'),
('Ravi', 'ravi@gmail.com', '9876543211', '2026-12-02'),
('Kiran', 'kiran@gmail.com', '9876543212', '2026-12-03');

-- 6. DISPLAY BOOKS
SELECT * FROM books;

-- 7. DISPLAY MEMBERS
SELECT * FROM members;

-- 8. SEARCH BOOK
SELECT * FROM books
WHERE category = 'Programming';

-- 9. UPDATE BOOK
UPDATE books
SET price = 550
WHERE book_id = 1;

-- 10. ISSUE BOOK
INSERT INTO issue_books
(book_id, member_id, issue_date, due_date)
VALUES
(1, 1, '2026-12-23', '2027-01-06');

-- 11. VIEW ISSUED BOOKS
SELECT
    i.issue_id,
    b.book_name,
    m.member_name,
    i.issue_date,
    i.due_date
FROM issue_books i
JOIN books b ON i.book_id = b.book_id
JOIN members m ON i.member_id = m.member_id;

-- 12. RETURN BOOK
UPDATE issue_books
SET return_date = '2026-12-30'
WHERE issue_id = 1;

-- 13. BOOK CATEGORY REPORT
SELECT category, COUNT(*) AS total_titles
FROM books
GROUP BY category;

-- 14. TOTAL BOOK QUANTITY
SELECT SUM(quantity) AS available_books
FROM books;

-- 15. LATE RETURN FINE (Rs. 5 per day)
SELECT
    issue_id,
    GREATEST(DATEDIFF(return_date, due_date), 0) * 5 AS fine
FROM issue_books
WHERE return_date IS NOT NULL;

-- 16. CURRENTLY ISSUED BOOKS
SELECT * FROM issue_books
WHERE return_date IS NULL;

-- 17. CREATE VIEW
CREATE VIEW library_report AS
SELECT
    b.book_name,
    m.member_name,
    i.issue_date,
    i.due_date,
    i.return_date
FROM issue_books i
JOIN books b ON i.book_id = b.book_id
JOIN members m ON i.member_id = m.member_id;

-- 18. DISPLAY VIEW
SELECT * FROM library_report;

-- 19. COUNT MEMBERS
SELECT COUNT(*) AS total_members
FROM members;

-- 20. DELETE BOOK (example)
-- DELETE FROM books WHERE book_id = 5;
