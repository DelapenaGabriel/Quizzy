-- ==============================================
--  Trivia Game Database Schema
--  PostgreSQL SQL File
-- ==============================================

-- Drop tables if they already exist (clean reset)
DROP TABLE IF EXISTS answer CASCADE;
DROP TABLE IF EXISTS question CASCADE;
DROP TABLE IF EXISTS category CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ==============================================
--  USERS TABLE
-- ==============================================
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'ROLE_USER'
);

-- ==============================================
--  CATEGORY TABLE
-- ==============================================
CREATE TABLE category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- ==============================================
--  QUESTION TABLE
-- ==============================================
CREATE TABLE question (
    id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES category(id) ON DELETE CASCADE,
    question_text TEXT NOT NULL
);

-- ==============================================
--  ANSWER TABLE
-- ==============================================
CREATE TABLE answer (
    id SERIAL PRIMARY KEY,
    question_id INT NOT NULL REFERENCES question(id) ON DELETE CASCADE,
    answer_text TEXT NOT NULL,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE
);

-- ==============================================
--  SEED DATA
-- ==============================================

-- USERS (password is "password" hashed using BCrypt)
INSERT INTO users (username, password_hash, role)
VALUES
('admin', '$2a$10$7EqJtq98hPqEX7fNZaFWoOZ0kZk9z2BdLZ8z4vZoG5Y6Y3MZ.gx1a', 'ROLE_ADMIN'),
('player1', '$2a$10$7EqJtq98hPqEX7fNZaFWoOZ0kZk9z2BdLZ8z4vZoG5Y6Y3MZ.gx1a', 'ROLE_USER');

-- CATEGORIES
INSERT INTO category (name) VALUES
('Science'),
('History'),
('Sports'),
('Entertainment');

-- QUESTIONS
INSERT INTO question (category_id, question_text) VALUES
(1, 'What planet is known as the Red Planet?'),
(1, 'What gas do plants absorb from the atmosphere?'),
(2, 'Who was the first President of the United States?'),
(2, 'In what year did World War II end?'),
(3, 'How many players are there in a baseball team?'),
(3, 'Which country won the 2018 FIFA World Cup?'),
(4, 'Who directed the movie "Inception"?'),
(4, 'Which singer is known as the "King of Pop"?');

-- ANSWERS
-- Question 1
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(1, 'Mars', TRUE),
(1, 'Venus', FALSE),
(1, 'Jupiter', FALSE),
(1, 'Saturn', FALSE);

-- Question 2
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(2, 'Oxygen', FALSE),
(2, 'Carbon Dioxide', TRUE),
(2, 'Nitrogen', FALSE),
(2, 'Helium', FALSE);

-- Question 3
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(3, 'George Washington', TRUE),
(3, 'Thomas Jefferson', FALSE),
(3, 'Abraham Lincoln', FALSE),
(3, 'John Adams', FALSE);

-- Question 4
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(4, '1945', TRUE),
(4, '1939', FALSE),
(4, '1950', FALSE),
(4, '1940', FALSE);

-- Question 5
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(5, '9', TRUE),
(5, '10', FALSE),
(5, '11', FALSE),
(5, '8', FALSE);

-- Question 6
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(6, 'France', TRUE),
(6, 'Brazil', FALSE),
(6, 'Germany', FALSE),
(6, 'Argentina', FALSE);

-- Question 7
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(7, 'Christopher Nolan', TRUE),
(7, 'Steven Spielberg', FALSE),
(7, 'James Cameron', FALSE),
(7, 'Quentin Tarantino', FALSE);

-- Question 8
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(8, 'Michael Jackson', TRUE),
(8, 'Elvis Presley', FALSE),
(8, 'Prince', FALSE),
(8, 'Freddie Mercury', FALSE);

-- ==============================================
--  VIEW FOR EASY CHECK
-- ==============================================
-- Join all data for testing
CREATE OR REPLACE VIEW trivia_overview AS
SELECT q.id AS question_id, c.name AS category, q.question_text,
       a.answer_text, a.is_correct
FROM question q
JOIN category c ON q.category_id = c.id
JOIN answer a ON q.id = a.question_id
ORDER BY q.id;

-- ==============================================
-- Done
-- ==============================================
