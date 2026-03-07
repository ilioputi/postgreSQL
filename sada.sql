-- 1. Таблица books
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    price NUMERIC(10, 2)
);
-- 2. Таблица categories (Категории/Жанры)
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

-- 3. Таблица book_categories (Связующая)
CREATE TABLE book_categories (
    book_id INT REFERENCES books(id),
    category_id INT REFERENCES categories(id),
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (book_id, category_id)
);
-- 1. Наполнение таблицы categories 
INSERT INTO categories (name) VALUES
('Фантастика'),
('Детектив'),
('Роман'),
('Психология'),
('Бизнес'),
('Программирование'),
('История'),
('Триллер'),
('Детское'),
('Классика');
-- 2. Наполнение таблицы books 
INSERT INTO books (title, price) VALUES
('Гарри Поттер и философский камень', 550.00),
('Преступление и наказание', 720.50),
('1984', 680.00),
('Шантарам', 950.00),
('Искусственный интеллект: Современный подход', 2500.00),
('Путь художника', 880.00),
('Черный лебедь. Под знаком непредсказуемости', 1200.00),
('Архипелаг ГУЛАГ', 1500.00),
('Гордость и предубеждение', 450.75),
('Код да Винчи', 800.00);
-- Книги с несколькими категориями


-- 'Гарри Поттер' - Детское, Фантастика
INSERT INTO book_categories (book_id, category_id) VALUES
((SELECT id FROM books WHERE title = 'Гарри Поттер и философский камень'), (SELECT id FROM categories WHERE name = 'Детское')),
((SELECT id FROM books WHERE title = 'Гарри Поттер и философский камень'), (SELECT id FROM categories WHERE name = 'Фантастика'));

-- '1984' - Фантастика, Классика, Триллеры
INSERT INTO book_categories (book_id, category_id) VALUES
((SELECT id FROM books WHERE title = '1984'), (SELECT id FROM categories WHERE name = 'Фантастика')),
((SELECT id FROM books WHERE title = '1984'), (SELECT id FROM categories WHERE name = 'Классика')),
((SELECT id FROM books WHERE title = '1984'), (SELECT id FROM categories WHERE name = 'Триллер'));

-- 'Код да Винчи' - Детектив, Триллер
INSERT INTO book_categories (book_id, category_id) VALUES
((SELECT id FROM books WHERE title = 'Код да Винчи'), (SELECT id FROM categories WHERE name = 'Детектив')),
((SELECT id FROM books WHERE title = 'Код да Винчи'), (SELECT id FROM categories WHERE name = 'Триллер'));

-- Остальные книги (по одной категории для простоты, кроме тех, что уже имеют несколько)

INSERT INTO book_categories (book_id, category_id) VALUES
-- Преступление и наказание - Классика
((SELECT id FROM books WHERE title = 'Преступление и наказание'), (SELECT id FROM categories WHERE name = 'Классика')),
-- Шантарам - Роман
((SELECT id FROM books WHERE title = 'Шантарам'), (SELECT id FROM categories WHERE name = 'Роман')),
-- Искусственный интеллект: Современный подход - Программирование
((SELECT id FROM books WHERE title = 'Искусственный интеллект: Современный подход'), (SELECT id FROM categories WHERE name = 'Программирование')),
-- Путь художника - Психология
((SELECT id FROM books WHERE title = 'Путь художника'), (SELECT id FROM categories WHERE name = 'Психология')),
-- Черный лебедь. Под знаком непредсказуемости - Бизнес
((SELECT id FROM books WHERE title = 'Черный лебедь. Под знаком непредсказуемости'), (SELECT id FROM categories WHERE name = 'Бизнес')),
-- Архипелаг ГУЛАГ - История
((SELECT id FROM books WHERE title = 'Архипелаг ГУЛАГ'), (SELECT id FROM categories WHERE name = 'История')),
-- Гордость и предубеждение - Классика
((SELECT id FROM books WHERE title = 'Гордость и предубеждение'), (SELECT id FROM categories WHERE name = 'Классика'))

DELETE FROM book_categories
WHERE book_id = (SELECT id FROM books WHERE title = 'Гарри Поттер и философский камень')
  AND category_id = (SELECT id FROM categories WHERE name = 'Детское');

--3
SELECT
    b.title AS "Название книги",
    c.name AS "Жанр"
FROM
    books b
JOIN
    book_categories bc ON b.id = bc.book_id
JOIN
    categories c ON bc.category_id = c.id
ORDER BY
    "Название книги", "Жанр";
--
SELECT
    b.title AS "Название книги",
    b.price AS "Цена"
FROM
    books b
JOIN
    book_categories bc ON b.id = bc.book_id
JOIN
    categories c ON bc.category_id = c.id
WHERE
    c.name = 'Программирование';
--
SELECT
    c.name AS "Название жанра",
    COUNT(bc.book_id) AS "Количество книг"
FROM
    categories c
JOIN
    book_categories bc ON c.id = bc.category_id
GROUP BY
    c.name
HAVING
    COUNT(bc.book_id) > 2
ORDER BY
    "Количество книг" DESC;
--
SELECT
    c.name AS "Название жанра",
    AVG(b.price) AS "Средняя цена"
FROM
    categories c
JOIN
    book_categories bc ON c.id = bc.category_id
JOIN
    books b ON bc.book_id = b.id
GROUP BY
    c.name
ORDER BY
    "Средняя цена" DESC;

--

SELECT
    b.title AS "Название книги",
    COUNT(bc.category_id) AS "Количество категорий"
FROM
    books b
JOIN
    book_categories bc ON b.id = bc.book_id
GROUP BY
    b.title
HAVING
    COUNT(bc.category_id) > 2
ORDER BY
    "Количество категорий" DESC;
