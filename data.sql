-- ==============================================================================
-- CanteenFlow - Seed Data (Idempotent / Safe for Repeated Execution)
-- ==============================================================================
-- System: Campus Pre-Order & Token Management System
-- Database: canteenflow_db
-- ==============================================================================
-- NOTE: Uses INSERT IGNORE so that existing rows, updated prices, customized
-- descriptions, and staff stock changes (e.g., Sold Out) are NEVER overwritten
-- if this script is executed more than once.
-- ==============================================================================

USE `canteenflow_db`;

-- ------------------------------------------------------------------------------
-- Seed Default Demo Accounts
-- Passwords stored as BCrypt hashes:
--   staff@canteenflow.com   -> staff123
--   student@canteenflow.com -> student123
-- ------------------------------------------------------------------------------
INSERT IGNORE INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`)
VALUES
  (1, 'Canteen Admin', 'staff@canteenflow.com', '$2a$10$CNCW16LlyEkF/jLOC8L/D.m.oNb0oJcehgrrY4fW07L8IksWORH2O', 'STAFF', NOW(6)),
  (2, 'Rahul Sharma', 'student@canteenflow.com', '$2a$10$tNrtOfTmyGM19Z1ctem57uPeSlIazKrmsAKkcz2NL.RD6AkrZkJx.', 'STUDENT', NOW(6));

-- ------------------------------------------------------------------------------
-- Seed Sample Campus Canteen Menu Items (8 Staple Items)
-- ------------------------------------------------------------------------------
INSERT IGNORE INTO `menu_items` (`id`, `name`, `description`, `price`, `category`, `available`, `image_url`)
VALUES
  (1, 'Masala Dosa', 'Crispy golden crepe filled with spiced potato mash, served with coconut chutney & piping hot sambar.', 60.00, 'Breakfast', b'1', 'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=500&auto=format&fit=crop&q=60'),
  (2, 'Idli Sambar (2 pcs)', 'Soft steamed rice cakes served with traditional spiced lentil stew and coconut dip.', 40.00, 'Breakfast', b'1', 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=500&auto=format&fit=crop&q=60'),
  (3, 'Veg Grilled Sandwich', 'Toasted bread stuffed with tomatoes, cucumbers, capsicum, potato, and tangy mint chutney.', 50.00, 'Snacks', b'1', 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=500&auto=format&fit=crop&q=60'),
  (4, 'Crispy Veg Burger', 'Herb-seasoned crunchy patty with iceberg lettuce, sliced tomatoes, onions, and creamy mayo.', 70.00, 'Snacks', b'1', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500&auto=format&fit=crop&q=60'),
  (5, 'Paneer Kathi Roll', 'Warm flatbread rolled with marinated spicy paneer cubes, crunchy peppers, and mint sauce.', 80.00, 'Snacks', b'1', 'https://images.unsplash.com/photo-1626777552726-4a6b54c97e46?w=500&auto=format&fit=crop&q=60'),
  (6, 'Veg Fried Rice', 'Fragrant long-grain rice tossed in wok with fresh vegetables, garlic, and oriental sauces.', 110.00, 'Meals', b'1', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500&auto=format&fit=crop&q=60'),
  (7, 'Cold Coffee', 'Rich creamy chilled milk blended with espresso roast coffee and chocolate drizzle.', 45.00, 'Beverages', b'1', 'https://images.unsplash.com/photo-1517701550927-30cf4ba1dba5?w=500&auto=format&fit=crop&q=60'),
  (8, 'Masala Chai', 'Signature boiled Indian tea brewed with crushed ginger, green cardamom, and herbs.', 20.00, 'Beverages', b'1', 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=500&auto=format&fit=crop&q=60');
