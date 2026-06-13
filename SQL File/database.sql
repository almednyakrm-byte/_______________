CREATE DATABASE IF NOT EXISTS `ultimate_db`;
USE `ultimate_db`;

CREATE TABLE IF NOT EXISTS `users` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role ENUM('admin','staff','customer') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `users` (fullname, email, password, phone, role) VALUES ('مدير النظام', 'admin@admin.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '1234567890', 'admin');
INSERT IGNORE INTO `users` (fullname, email, password, phone, role) VALUES ('موظف', 'staff@demo.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0987654321', 'staff');
INSERT IGNORE INTO `users` (fullname, email, password, phone, role) VALUES ('زبون', 'customer@demo.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '1122334455', 'customer');

CREATE TABLE IF NOT EXISTS `rooms` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    type ENUM('single','double','suite'),
    price_per_night DECIMAL(10,2),
    is_available BOOLEAN DEFAULT TRUE,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `rooms` (room_number, type, price_per_night, is_available, description) VALUES ('101', 'single', 50.0, True, 'غرفة بإطلالة');
INSERT IGNORE INTO `rooms` (room_number, type, price_per_night, is_available, description) VALUES ('102', 'double', 80.0, True, 'غرفة مزدوجة');
INSERT IGNORE INTO `rooms` (room_number, type, price_per_night, is_available, description) VALUES ('201', 'suite', 150.0, True, 'جناح فاخر');

CREATE TABLE IF NOT EXISTS `bookings` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    room_id INT,
    checkin_date DATE,
    checkout_date DATE,
    total_price DECIMAL(10,2),
    status ENUM('confirmed','checked_in','checked_out','cancelled') DEFAULT 'confirmed',
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `bookings` (user_id, room_id, checkin_date, checkout_date, total_price, status) VALUES (2, 1, '2024-03-15', '2024-03-17', 100.0, 'confirmed');
INSERT IGNORE INTO `bookings` (user_id, room_id, checkin_date, checkout_date, total_price, status) VALUES (3, 2, '2024-03-20', '2024-03-22', 160.0, 'confirmed');

