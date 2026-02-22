CREATE TABLE inventory (
    id INT PRIMARY KEY,
    item_name VARCHAR(255) NOT NULL,
    quantity INT DEFAULT 0,
    category VARCHAR(50),
    is_available BOOLEAN
);