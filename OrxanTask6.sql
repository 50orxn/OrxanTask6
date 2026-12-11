-- (a) 
SELECT b.Title AS KitabAdi, a.FullName AS Muellif, b.PublishYear, b.Price
FROM Books b
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;

-- (b) 
SELECT b.BookId, b.Title
FROM Books b
LEFT JOIN Loans l ON b.BookId = l.BookId
WHERE l.LoanId IS NULL;

-- (c) 
SELECT m.FullName AS UzvAdi, COUNT(l.LoanId) AS IcareSayi
FROM Members m
LEFT JOIN Loans l ON m.MemberId = l.MemberId
GROUP BY m.MemberId, m.FullName;

-- (d) 
SELECT b.Title AS KitabAdi, m.FullName AS UzvAdi, l.LoanDate AS GoturulmeTarixi
FROM Loans l
INNER JOIN Books b ON l.BookId = b.BookId
INNER JOIN Members m ON l.MemberId = m.MemberId
WHERE l.ReturnDate IS NULL;