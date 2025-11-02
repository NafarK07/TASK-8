USE LibraryManagement;

DELIMITER $$

-- Stored Procedure: Get books by author
CREATE PROCEDURE GetBooksByAuthor(IN authorName VARCHAR(100))
BEGIN
    SELECT 
        b.book_id,
        b.title,
        b.publication_year
    FROM Books b
    JOIN Book_Authors ba ON b.book_id = ba.book_id
    JOIN Authors a ON a.author_id = ba.author_id
    WHERE CONCAT(a.first_name, ' ', a.last_name) = authorName;
END $$

-- Run:
CALL GetBooksByAuthor('J.K. Rowling'); $$


-- Stored Procedure with IN and OUT parameters: Count books by year
CREATE PROCEDURE CountBooksByYear(IN pub_year INT, OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total
    FROM Books
    WHERE publication_year = pub_year;
END $$

-- Run:
CALL CountBooksByYear(2020, @book_count);
SELECT @book_count; $$


-- Function: Calculate fine based on overdue days
CREATE FUNCTION CalculateFine(days_late INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE fine DECIMAL(10,2);
    IF days_late <= 0 THEN
        SET fine = 0;
    ELSEIF days_late <= 5 THEN
        SET fine = days_late * 5;
    ELSE
        SET fine = (5 * 5) + ((days_late - 5) * 10);
    END IF;
    RETURN fine;
END $$

-- Use the function in query:
SELECT member_id, book_id, CalculateFine(7) AS fine_amount
FROM Borrowings; $$


-- Function: Count total borrowed books by member
CREATE FUNCTION TotalBorrowed(memberId INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM Borrowings
    WHERE member_id = memberId;
    RETURN total;
END $$

-- Use function:
SELECT member_id, TotalBorrowed(member_id) AS borrowed_books
FROM Members; $$

DELIMITER ;

