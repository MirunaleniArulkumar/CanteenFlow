-- ==============================================================================
-- CanteenFlow - Database Schema Definition (MySQL 8.0+)
-- ==============================================================================
-- System: Campus Pre-Order & Token Management System
-- Database: canteenflow_db
-- ==============================================================================

CREATE DATABASE IF NOT EXISTS `canteenflow_db`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE `canteenflow_db`;

-- ------------------------------------------------------------------------------
-- Table: users
-- Roles: STUDENT, STAFF
-- Passwords stored exclusively as BCrypt hashes
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `created_at` DATETIME(6) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` ENUM('STAFF', 'STUDENT') NOT NULL DEFAULT 'STUDENT',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- Table: menu_items
-- Food items catalog with categories and stock availability
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `menu_items` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `description` VARCHAR(500) DEFAULT NULL,
  `price` DECIMAL(10, 2) NOT NULL,
  `category` VARCHAR(255) NOT NULL,
  `available` BIT(1) NOT NULL DEFAULT b'1',
  `image_url` VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_menu_category` (`category`),
  KEY `idx_menu_available` (`available`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- Table: orders
-- Orders with sequential tokens (e.g., CF-101) and 4-stage lifecycle:
-- ORDERED -> PREPARING -> READY -> COLLECTED
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `orders` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `token_number` VARCHAR(32) NOT NULL,
  `customer_name` VARCHAR(255) NOT NULL,
  `customer_phone` VARCHAR(255) DEFAULT NULL,
  `status` ENUM('ORDERED', 'PREPARING', 'READY', 'COLLECTED') NOT NULL DEFAULT 'ORDERED',
  `total_amount` DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  `created_at` DATETIME(6) NOT NULL,
  `updated_at` DATETIME(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_orders_token_number` (`token_number`),
  KEY `idx_orders_status` (`status`),
  KEY `idx_orders_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- Table: order_items
-- Order line items linked to menu_items and parent orders
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `order_id` BIGINT NOT NULL,
  `menu_item_id` BIGINT NOT NULL,
  `quantity` INT NOT NULL,
  `price_at_order` DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_order_items_order_idx` (`order_id`),
  KEY `fk_order_items_menu_item_idx` (`menu_item_id`),
  CONSTRAINT `fk_order_items_order`
    FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_menu_item`
    FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`)
    ON UPDATE CASCADE,
  CONSTRAINT `chk_order_item_quantity` CHECK (`quantity` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
