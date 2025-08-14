CREATE DATABASE IF NOT EXISTS repairx;
USE repairx;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  password VARCHAR(100),
  role ENUM('user', 'provider')
);

CREATE TABLE services (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category VARCHAR(100),
  description TEXT,
  price DECIMAL(10,2)
);

INSERT INTO services (category, description, price) VALUES
('AC Repair', 'Professional AC servicing and gas refill.', 799.00),
('Electrician', 'General electrical fixes and wiring.', 299.00),
('Plumbing', 'Leakage and pipe repair work.', 399.00),
('Laptop Repair', 'Screen, keyboard, or OS reinstallation.', 699.00);

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  provider_id INT,
  service_id INT,
  date DATE,
  status VARCHAR(50)
);

CREATE TABLE reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  provider_id INT,
  rating INT,
  message TEXT
);
