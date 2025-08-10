-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 10, 2025 at 09:19 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fruit_shop`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `status`, `created_at`) VALUES
(1, 'Trái cây tươi', 'Các loại trái cây tươi ngon', 'active', '2025-07-13 09:23:29'),
(2, 'Rau củ quả', 'Rau củ quả sạch', 'active', '2025-07-13 09:23:29'),
(3, 'Hạt giống', 'Các loại hạt giống chất lượng', 'active', '2025-07-13 09:23:29'),
(4, 'Cây giống', 'Cây giống các loại', 'active', '2025-07-13 09:23:29'),
(5, 'Thực phẩm khô', 'Các loại thực phẩm khô', 'active', '2025-07-13 09:23:29');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','shipping','delivered','cancelled') DEFAULT 'pending',
  `shipping_address` text DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `total_amount`, `status`, `shipping_address`, `phone`, `notes`, `created_at`, `updated_at`) VALUES
(1, NULL, 29000.00, 'pending', 'Hnoi', '08712313123', 'Nhanh nhé.', '2025-07-21 04:10:33', '2025-07-21 04:10:33'),
(2, NULL, 58000.00, 'pending', 'Hnoi', '08712313123', 'Hihi', '2025-07-24 15:21:35', '2025-07-24 15:21:35'),
(3, NULL, 29000.00, 'pending', 'Hnoi', '08712313123', '', '2025-07-27 14:25:11', '2025-07-27 14:25:11'),
(4, NULL, 80000.00, 'pending', 'Hnoi', '08712313123', '', '2025-07-27 17:02:09', '2025-07-28 00:47:37'),
(5, 3, 87000.00, 'pending', 'Đội 1 - Thôn Ba Nhà - Xã Quốc Oai', '0878922005', 'Nhanh nhaaaa', '2025-07-28 01:59:14', '2025-07-28 01:59:14'),
(6, 4, 50.00, 'pending', 'Hnoi', '01234567899', '', '2025-08-06 17:23:43', '2025-08-06 17:23:43');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `order_detail_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(6, 6, 10, 1, 50.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `product_img` varchar(255) DEFAULT NULL,
  `product_description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT 'Clean fruit',
  `category_id` int(11) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `is_featured` tinyint(1) DEFAULT 0,
  `is_on_sale` tinyint(1) DEFAULT 0,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `product_price`, `quantity`, `product_img`, `product_description`, `category`, `category_id`, `status`, `is_featured`, `is_on_sale`, `sale_price`, `created_at`, `updated_at`) VALUES
(1, 'Táo đỏ', 45000.00, 100, 'uploads/tao_do.jpg', 'Táo đỏ tươi ngon, giòn ngọt', 'Clean fruit', 1, 'active', 1, 0, NULL, '2025-07-13 09:23:29', '2025-07-27 15:29:32'),
(2, 'Cam sành', 35000.00, 80, 'uploads/cam_sanh.jpg', 'Cam sành ngọt mát', 'Clean vegetables', 1, 'active', 1, 1, 30000.00, '2025-07-13 09:23:29', '2025-08-07 07:13:27'),
(3, 'Chuối tiêu', 25000.00, 150, 'uploads/Chuoi_tieu.jpg', 'Chuối tiêu chín tự nhiên', 'Clean fruit', 1, 'active', 0, 0, NULL, '2025-07-13 09:23:29', '2025-07-27 16:00:00'),
(4, 'Xoài cát', 55000.00, 60, 'uploads/xoai_cat.jpg', 'Xoài cát thơm ngọt', 'Clean vegetables', 1, 'active', 1, 0, NULL, '2025-07-13 09:23:29', '2025-08-07 07:13:27'),
(5, 'Cà chua', 20000.00, 196, 'uploads/ca_chua.jpg', 'Cà chua tươi sạch', 'Clean vegetables', 2, 'active', 0, 0, NULL, '2025-07-13 09:23:29', '2025-08-07 07:13:27'),
(6, 'Cà rốt', 15000.00, 120, 'uploads/ca_rot.jpg', 'Cà rốt tươi ngon', 'Clean vegetables', 2, 'active', 0, 1, 12000.00, '2025-07-13 09:23:29', '2025-08-07 07:13:27'),
(7, 'Táo Mỹ', 35000.00, 43, 'uploads/taomy.jpg', 'Táo Mỹ tươi ngon, nhập khẩu, đang khuyến mãi.', 'Clean fruit', 1, 'active', 0, 1, 29000.00, '2025-07-21 03:36:09', '2025-07-28 01:59:14'),
(8, 'Cam Úc', 40000.00, 40, 'uploads/cam_uc.jpg', 'Cam Úc mọng nước, ngọt, giảm giá sốc.', 'Clean vegetables', 1, 'active', 0, 1, 32000.00, '2025-07-21 03:36:09', '2025-08-07 07:13:27'),
(9, 'Nho Đen', 60000.00, 30, 'uploads/nho_den.jpg', 'Nho đen không hạt, giàu dinh dưỡng, giá tốt.', 'Clean fruit', 1, 'active', 0, 1, 48000.00, '2025-07-21 03:36:09', '2025-07-27 15:44:53'),
(10, 'Cam', 50.00, 19, 'uploads/cam_uc.jpg', 'Ngon', 'Clean vegetables', 1, 'active', 0, 0, 20.00, '2025-07-28 02:33:43', '2025-08-07 07:13:27'),
(11, 'Cam', 60000.00, 500, 'uploads/cam_sanh.jpg', 'Delicious', 'Clean vegetables', 2, 'active', 0, 1, 30000.00, '2025-08-07 06:25:56', '2025-08-07 07:13:27'),
(12, 'Hạt giống cà chua', 25000.00, 0, 'uploads/ca_chua.jpg', 'Hạt giống cà chua chất lượng cao, nảy mầm tốt', 'Seeds', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(13, 'Cây cam non', 150000.00, 0, 'uploads/cam_sanh.jpg', 'Cây cam non 6 tháng tuổi, khỏe mạnh', 'Seedling', NULL, 'active', 0, 1, 120000.00, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(14, 'Hạt giống dưa hấu', 30000.00, 0, 'uploads/ca_chua.jpg', 'Hạt giống dưa hấu ngọt, năng suất cao', 'Seeds', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(15, 'Cà rốt sạch', 35000.00, 0, 'uploads/ca_rot.jpg', 'Cà rốt sạch, không thuốc trừ sâu', 'Clean vegetables', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(16, 'Tư vấn trồng cây', 50000.00, 0, 'uploads/cam_uc.jpg', 'Dịch vụ tư vấn trồng cây ăn quả', 'Advise', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(17, 'Cây xoài non', 200000.00, 0, 'uploads/xoai_cat.jpg', 'Cây xoài non 1 năm tuổi', 'Seedling', NULL, 'active', 0, 1, 180000.00, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(18, 'Hạt giống ớt', 15000.00, 0, 'uploads/ca_chua.jpg', 'Hạt giống ớt cay, dễ trồng', 'Seeds', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(19, 'Rau cải sạch', 25000.00, 0, 'uploads/ca_rot.jpg', 'Rau cải sạch, tươi ngon', 'Clean vegetables', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27'),
(20, 'Tư vấn chăm sóc', 40000.00, 0, 'uploads/cam_uc.jpg', 'Dịch vụ tư vấn chăm sóc cây trồng', 'Advise', NULL, 'active', 0, 0, NULL, '2025-08-07 07:13:27', '2025-08-07 07:13:27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(20) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `firstname`, `lastname`, `email`, `password`, `role`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Tuan', 'Anh', 'tuananh123@gmail.com', '$2y$10$/IiObgKXOHvfmzAkUuoGIeTIgDQZa9bjJ35f9RPoNy1VJ0R7RV//q', 'user', '8712313123', 'Hnoi', '2025-07-28 01:44:29', '2025-07-28 01:44:29'),
(2, 'Admin', 'Pro', 'admin2@fruitshop.com', '$2y$10$vdo.xDNDQWSkrQR69X5fa.torlqryU9Dh7CEgZyuqFaKkVtEYHX/u', 'admin', '0999999999', 'Hanoi, Vietnam', '2025-07-28 01:43:03', '2025-07-28 01:43:03'),
(3, 'Hoang', 'Hue', 'hoanghue123@gmail.com', '$2y$10$hy32LQlOO0/0Df73RNk3o.jUHs8xKXm0iNYsWayQ8bBpJR5kACpCi', 'user', '0878922005', 'Đội 1 - Thôn Ba Nhà - Xã Quốc Oai', '2025-07-28 01:55:26', '2025-07-28 01:55:26'),
(4, 'Mai', 'Trang', 'maitrang@gmail.com', '$2y$10$Tdp7RbvJUrrAHLM3wwEYsed8L53Tz3UEq4LuEPGt5doNG8DSlYYS2', 'user', '01234567899', 'Hnoi', '2025-08-06 17:18:47', '2025-08-06 17:18:47'),
(5, 'Trang', 'Anh', 'tranganh05@gmail.com', '$2y$10$0TOWzXgR/aOWJJrNToqyMuO6jqLoyGpCdSDIefyCA8nGPn6sUtXZ6', 'user', '0705158986', 'Đội 1 - Thôn Ba Nhà - Xã Quốc Oai-TpHn', '2025-08-07 06:16:23', '2025-08-07 07:34:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `cart_ibfk_1` (`user_id`),
  ADD KEY `cart_ibfk_2` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `orders_ibfk_1` (`user_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `order_details_ibfk_2` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
