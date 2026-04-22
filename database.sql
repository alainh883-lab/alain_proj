-- Monixi Real Estate Database Schema
-- Run this SQL in your MySQL database (phpMyAdmin)

-- Create database
CREATE DATABASE IF NOT EXISTS monixi_real_estate;
USE monixi_real_estate;

-- Users table (includes both regular users and commissioners)
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role ENUM('user', 'commissioner', 'admin') DEFAULT 'user',
    profile_image VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Properties table (houses for sale/rent)
CREATE TABLE IF NOT EXISTS properties (
    id INT PRIMARY KEY AUTO_INCREMENT,
    commissioner_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    property_type ENUM('sale', 'rent') NOT NULL,
    price DECIMAL(15,2) NOT NULL,
    location VARCHAR(200) NOT NULL,
    district VARCHAR(100),
    sector VARCHAR(100),
    bedrooms INT DEFAULT 0,
    bathrooms INT DEFAULT 0,
    plot_size VARCHAR(50),
    construction_area VARCHAR(50),
    year_built INT,
    featured_image VARCHAR(255),
    status ENUM('available', 'sold', 'rented', 'pending') DEFAULT 'available',
    is_featured TINYINT(1) DEFAULT 0,
    views INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (commissioner_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Property images table (multiple images per property)
CREATE TABLE IF NOT EXISTS property_images (
    id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT NOT NULL,
    image_path VARCHAR(255) NOT NULL,
    is_primary TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE CASCADE
);

-- Likes table (users can like properties)
CREATE TABLE IF NOT EXISTS likes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    property_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE CASCADE,
    UNIQUE KEY unique_like (user_id, property_id)
);

-- Messages table (chat between users and commissioners)
CREATE TABLE IF NOT EXISTS messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    property_id INT,
    message TEXT NOT NULL,
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE SET NULL
);

-- Admin users (seed data - password is 'admin123' hashed)
INSERT INTO users (name, email, password, role) VALUES 
('Admin', 'admin@monixi.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- Sample commissioner (password is 'password123')
INSERT INTO users (name, email, password, phone, role) VALUES 
('John Commissioner', 'john@monixi.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '+250788000000', 'commissioner');

-- Sample properties
INSERT INTO properties (commissioner_id, title, description, property_type, price, location, district, bedrooms, bathrooms, plot_size, construction_area, is_featured) VALUES 
(2, 'Modern Villa in Kigali', 'Beautiful modern villa with stunning city views. Features include spacious rooms, modern kitchen, and private garden.', 'sale', 250000000, 'Kanyonga, Kigali', 'Kigali City', 5, 4, '500m²', '350m²', 1),
(2, 'Cozy Apartment in Town', 'Perfect for young professionals. Close to amenities and transport.', 'rent', 500000, 'Kimihurura, Kigali', 'Kigali City', 2, 1, '80m²', '70m²', 0),
(2, 'Family House in Kanombe', 'Spacious family home with large backyard. Great for families.', 'sale', 180000000, 'Kanombe, Kigali', 'Kigali City', 4, 3, '400m²', '250m²', 0);

