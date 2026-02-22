CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author_first_name VARCHAR(100),
    author_last_name VARCHAR(100),
    publication_year INT,
    isbn VARCHAR(13) UNIQUE,
    pages INT CHECK (pages > 0),
    is_borrowed BOOLEAN DEFAULT FALSE
);

INSERT INTO books (title, author_first_name, author_last_name, publication_year, isbn, pages) VALUES
('Война и мир', 'Лев', 'Толстой', 1869, '9785457689049', 1225),
('Сто лет одиночества', 'Габриэль Гарсиа', 'Маркес', 1967, '9785171113185', 416),
('1984', 'Джордж', 'Оруэлл', 1949, '9785389096750', 328),
('Мастер и Маргарита', 'Михаил', 'Булгаков', 1967, '9785170904464', 432),
('Преступление и наказание', 'Федор', 'Достоевский', 1866, '9785389056142', 671),
('Гарри Поттер и философский камень', 'Джоан', 'Роулинг', 1997, '9785353028205', 318),
('Чистый код: Совершенство программной инженерии', 'Роберт', 'Мартин', 2008, '9785932861817', 464),
('Алгоритмы: Построение и анализ', 'Томас', 'Кормен', 2009, '9785691002661', 1328),
('Совершенный код', 'Стив', 'Макконнелл', 2000, '9785932860537', 864),
('Грокаем алгоритмы', 'Адитья', 'Бхаргава', 2016, '9785691002883', 256),
('Современное программирование', 'Джон', 'Смит', 2018, '9781234567890', 400),
('Программирование на Python: полное руководство', 'Эрик', 'Мэттис', 2020, '9785001464976', 784),
('Искусство программирования', 'Дональд', 'Кнут', 1997, '9785496014328', 1000);
-- 1
SELECT
    author_first_name || ' ' || author_last_name AS full_author_name
FROM
    books;
-- 2
SELECT
    *
FROM
    books
ORDER BY
    publication_year DESC
LIMIT 3 OFFSET 3;
-- 3
SELECT
    author_first_name || ' ' || author_last_name AS author_full_name,
    MAX(pages) AS max_pages_in_category
FROM
    books
GROUP BY
    author_first_name, author_last_name
HAVING
    SUM(pages) > 1000
ORDER BY
    author_full_name;
-- 4
UPDATE books
SET is_borrowed = TRUE
WHERE title = 'Чистый код: Совершенство программной инженерии';
-- 5
SELECT
    *
FROM
    books
WHERE
    title ILIKE '%Программирование%' AND publication_year > 2015;