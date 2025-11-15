-- Database Setup for User Management Application
-- Make sure MySQL is installed and running before executing this script

-- Create the database
CREATE DATABASE IF NOT EXISTS itelective;

-- Use the database
USE itelective;

-- Create the meal table
CREATE TABLE IF NOT EXISTS meal (
    idmeal INT AUTO_INCREMENT PRIMARY KEY,
    meal VARCHAR(101) NOT NULL,
    category VARCHAR(25),
    area VARCHAR(25),
    instructions VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO meal (meal, category, area, instructions) VALUES
('Chicken Adobo', 'Main Course', 'Filipino', 'Marinate chicken in soy sauce and vinegar, then simmer until tender'),
('Sinigang na Baboy', 'Soup', 'Filipino', 'Boil pork with tamarind and vegetables until tender'),
('Lumpia Shanghai', 'Appetizer', 'Filipino', 'Wrap ground pork mixture in spring roll wrapper and deep fry'),
('Pancit Canton', 'Noodles', 'Filipino', 'Stir fry noodles with vegetables and meat'),
('Lechon Kawali', 'Main Course', 'Filipino', 'Deep fry pork belly until crispy, serve with liver sauce');

-- Verify the data was inserted
SELECT * FROM meal;

-- Show table structure
DESCRIBE meal;
