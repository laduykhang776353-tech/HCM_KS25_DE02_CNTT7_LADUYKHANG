CREATE DATABASE LibraryManagement;

USE LibraryManagement;

-- TAO BANG BOOK
CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150),
    Author VARCHAR(100),
    PublishYear INT,
    Quantity INT
);

-- TAO BANG DOC GIA
CREATE TABLE Reader (
    ReaderID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    BirthDate DATE
);

-- TAO BANG PHIEU MUON
CREATE TABLE Borrow_Card (
    BorrowID INT PRIMARY KEY,
    BorrowDate DATE,
    DueDate DATE,
    ReaderID INT,
    FOREIGN KEY (ReaderID) REFERENCES Reader(ReaderID)
);

-- CHI TIET MUON OR DANG KY
CREATE TABLE Borrow_Detail (
    BorrowID INT,
    BookID INT,
    BookCondition VARCHAR(20),
    Fee DECIMAL(10,2),
    PRIMARY KEY (BorrowID, BookID),
    FOREIGN KEY (BorrowID) REFERENCES Borrow_Card(BorrowID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);

-- THEM COT DIA CHI
ALTER TABLE Reader
ADD Address TEXT;

-- THAY DOI NAM XUAT BAN THANH NAM PHAT HANH
ALTER TABLE Book
CHANGE PublishYear NamPhatHanh INT;

-- XOA BANG
 DROP TABLE Borrow_Detail;
 DROP TABLE Borrow_Card;

-- THEM DU LIEU CHO TABLE BOOK
INSERT INTO Book VALUES
(1, 'Mat Biec', 'Nguyen Nhat Anh', 2010, 10),
(2, 'Cho Toi Xin Mot Ve Tuoi Tho', 'Nguyen Nhat Anh', 2008, 8),
(3, 'Dac Nhan Tam', 'Dale Carnegie', 2000, 5),
(4, 'Tuoi Tre Dang Gia Bao Nhieu', 'Rosie Nguyen', 2016, 7),
(5, 'Nha Gia Kim', 'Paulo Coelho', 1998, 6);

-- THEM DU LIEU CHO TABLE READER
INSERT INTO Reader VALUES
(1, 'Nguyen Van A', 'a@gmail.com', '0123456789', '2000-01-01', 'HCM'),
(2, 'Tran Thi B', NULL, '0987654321', '2001-02-02', 'HN'),
(3, 'Le Van C', 'c@gmail.com', '0111111111', '1999-03-03', 'DN'),
(4, 'Pham Thi D', NULL, '0222222222', '2002-04-04', 'HCM'),
(5, 'Hoang Van E', 'e@gmail.com', '0333333333', '1998-05-05', 'CT');

-- THEM DU LIEU CH0 BORROW-CARD
INSERT INTO Borrow_Card VALUES
(1, '2025-04-01', '2025-04-10', 1),
(2, '2025-04-02', '2025-04-11', 2),
(3, '2025-04-03', '2025-04-12', 3),
(4, '2025-04-04', '2025-04-13', 4),
(5, '2025-04-05', '2025-04-14', 5);

-- THEM DU LIEU CHO BORROW_DETAIL
INSERT INTO Borrow_Detail VALUES
(1, 1, 'Moi', 5000),
(2, 2, 'Cu', 3000),
(3, 3, 'Moi', 4000),
(4, 4, 'Cu', 2000),
(5, 5, 'Moi', 3500);

-- CAP NHAT SACH TANG SO LUOWNG SACH LEN 5 CUON DOI VOIW SACH COS TA GIA LA NGUYEN NHAT ANH
UPDATE Book
SET Quantity = Quantity + 5
WHERE Author = 'Nguyen Nhat Anh';

-- XOA THONG TIN TAC GIA CHUA DE LAIJ EMAIL
DELETE FROM Reader
WHERE Email IS NULL;

-- TIMF TAT CA CAC SACH SUAT BAN TUW NAM 2015 DEN 2023
SELECT *
FROM Book
WHERE NamPhatHanh BETWEEN 2015 AND 2023;


-- HIEN THI HO TEN VAF MA PHIEU MUOWN CUAR NHUNG NGUOIW DA MUOWN SACH TRONG THANG 4 NAM 2026
SELECT R.FullName, B.BorrowID
FROM Reader R
JOIN Borrow_Card B ON R.ReaderID = B.ReaderID
WHERE MONTH(B.BorrowDate) = 4
AND YEAR(B.BorrowDate) = 2026;


-- LIET KE SACHDA DUOWC MUON TRONG PHIEU MUON CO MA LAF 'PM001'
SELECT Bo.Title
FROM Borrow_Card BC
JOIN Borrow_Detail BD ON BC.BorrowID = BD.BorrowID
JOIN Book Bo ON BD.BookID = Bo.BookID
WHERE BC.BorrowID = 'PM001';

-- HIEN THI THONG TIN NHUNG DOC GIAR DA MUON SACH 'LAP TRINH SQL CO BAN'
SELECT DISTINCT R.FullName, R.Phone
FROM Reader R
JOIN Borrow_Card BC ON R.ReaderID = BC.ReaderID
JOIN Borrow_Detail BD ON BC.BorrowID = BD.BorrowID
JOIN Book Bo ON BD.BookID = Bo.BookID
WHERE Bo.Title = 'Lap trinh SQL can ban';

-- HIEN THI CHI TIET CAC PHIEU MUON CUA NHUNG QUYEN SACH DO TAC GIA 'JACK LONDON'
SELECT BC.BorrowID, Bo.Title, BD.BookCondition
FROM Borrow_Card BC
JOIN Borrow_Detail BD ON BC.BorrowID = BD.BorrowID
JOIN Book Bo ON BD.BookID = Bo.BookID
WHERE Bo.Author = 'Jack London';