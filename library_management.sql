
CREATE TABLE books (
    book_id NUMBER PRIMARY KEY,
    book_name VARCHAR2(100),
    author_name VARCHAR2(100)
);

CREATE TABLE students (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(100),
    department VARCHAR2(50)
);

CREATE TABLE issue_records (
    issue_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    book_id NUMBER,
    issue_date DATE,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(book_id) REFERENCES books(book_id)
);

INSERT INTO books VALUES (1, 'Database Systems', 'Navathe');
INSERT INTO books VALUES (2, 'Python Basics', 'Guido');
INSERT INTO books VALUES (3, 'Java Programming', 'James Gosling');

INSERT INTO students VALUES (101, 'Arun', 'CSE');
INSERT INTO students VALUES (102, 'Priya', 'ECE');

INSERT INTO issue_records VALUES (1, 101, 1, SYSDATE);
INSERT INTO issue_records VALUES (2, 102, 2, SYSDATE);

COMMIT;

SELECT * FROM books;
SELECT * FROM students;

SELECT s.student_name, b.book_name, i.issue_date
FROM issue_records i
JOIN students s
ON i.student_id = s.student_id
JOIN books b
ON i.book_id = b.book_id;
