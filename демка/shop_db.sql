-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 03:33 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shop_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int NOT NULL,
  `name` enum('Ноутбуки','Видеокарты','Смартфоны','Комплектующие','Периферия') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`) VALUES
(1, 'Ноутбуки'),
(2, 'Видеокарты'),
(3, 'Смартфоны'),
(4, 'Комплектующие'),
(5, 'Периферия');

-- --------------------------------------------------------

--
-- Table structure for table `modification`
--

CREATE TABLE `modification` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `modification`
--

INSERT INTO `modification` (`id`, `name`) VALUES
(1, '16 ГБ'),
(2, 'Черный'),
(3, '1 ТБ SSD'),
(4, 'Белый'),
(5, '32 ГБ');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `order_date` date NOT NULL,
  `user_id` int DEFAULT NULL,
  `total_sum` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_date`, `user_id`, `total_sum`) VALUES
(1, '2026-11-20', 3, '120000.00'),
(2, '2026-11-21', 4, '65000.00'),
(3, '2026-11-22', 5, '150000.00'),
(4, '2026-11-22', 3, '45000.00'),
(5, '2026-11-23', 4, '2500.00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `stock_items_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price_one_item` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `stock_items_id`, `quantity`, `price_one_item`) VALUES
(1, 1, 1, 1, '120000.00'),
(2, 2, 2, 1, '65000.00'),
(3, 3, 3, 1, '150000.00'),
(4, 4, 4, 1, '45000.00'),
(5, 5, 5, 1, '2500.00');

-- --------------------------------------------------------

--
-- Table structure for table `podcategory`
--

CREATE TABLE `podcategory` (
  `id` int NOT NULL,
  `name` enum('Игровые','Офисные','Профессиональные','Бюджетные','Премиум') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `podcategory`
--

INSERT INTO `podcategory` (`id`, `name`) VALUES
(1, 'Игровые'),
(2, 'Офисные'),
(3, 'Профессиональные'),
(4, 'Бюджетные'),
(5, 'Премиум');

-- --------------------------------------------------------

--
-- Table structure for table `product_model`
--

CREATE TABLE `product_model` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `podcategory_id` int DEFAULT NULL,
  `photo` varchar(255) DEFAULT 'picture.png',
  `name_tovat` varchar(200) NOT NULL,
  `proizvoditel` varchar(100) NOT NULL,
  `opisanie` text NOT NULL,
  `harakteristiki` text NOT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `product_model`
--

INSERT INTO `product_model` (`id`, `category_id`, `podcategory_id`, `photo`, `name_tovat`, `proizvoditel`, `opisanie`, `harakteristiki`, `price`) VALUES
(1, 1, 1, 'picture.png', 'Ноутбук ASUS ROG', 'ASUS', 'Мощный игровой ноутбук', 'Процессор i7, экран 15.6', '120000.00'),
(2, 1, 2, 'picture.png', 'Ноутбук Lenovo IdeaPad', 'Lenovo', 'Для работы и учебы', 'Процессор i5, экран 14', '65000.00'),
(3, 2, 3, 'picture.png', 'Видеокарта RTX 4080', 'NVIDIA', 'Топовая видеокарта', 'Частота 2500 МГц, 16GB', '150000.00'),
(4, 3, 5, 'picture.png', 'Монитор Samsung Odyssey', 'Samsung', 'Изогнутый игровой монитор', '27 дюймов, 240 Гц', '45000.00'),
(5, 4, 4, 'picture.png', 'Мышь Logitech G102', 'Logitech', 'Игровая мышь', '8000 DPI, проводная', '2500.00');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int NOT NULL,
  `name` enum('Администратор','Менеджер','Авторизованный пользователь') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'Администратор'),
(2, 'Менеджер'),
(3, 'Авторизованный пользователь');

-- --------------------------------------------------------

--
-- Table structure for table `stock_items`
--

CREATE TABLE `stock_items` (
  `id` int NOT NULL,
  `product_model_id` int NOT NULL,
  `modification_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `stock_items`
--

INSERT INTO `stock_items` (`id`, `product_model_id`, `modification_id`, `quantity`) VALUES
(1, 1, 1, 5),
(2, 1, 3, 2),
(3, 2, 1, 10),
(4, 3, 5, 3),
(5, 4, 2, 7);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `otcestvo` varchar(100) NOT NULL,
  `login` varchar(150) DEFAULT NULL,
  `role` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `lastname`, `name`, `otcestvo`, `login`, `role`) VALUES
(1, 'Иванов', 'Иван', 'Иванович', 'admin', 1),
(2, 'Петров', 'Петр', 'Петрович', 'manager', 2),
(3, 'Сидоров', 'Сидор', 'Сидорович', 'user1', 3),
(4, 'Смирнова', 'Анна', 'Алексеевна', 'user2', 3),
(5, 'Кузнецов', 'Дмитрий', 'Сергеевич', 'user3', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modification`
--
ALTER TABLE `modification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `stock_items_id` (`stock_items_id`);

--
-- Indexes for table `podcategory`
--
ALTER TABLE `podcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_model`
--
ALTER TABLE `product_model`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `podcategory_id` (`podcategory_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_items`
--
ALTER TABLE `stock_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_model_id` (`product_model_id`),
  ADD KEY `modification_id` (`modification_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`),
  ADD KEY `role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `modification`
--
ALTER TABLE `modification`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `podcategory`
--
ALTER TABLE `podcategory`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product_model`
--
ALTER TABLE `product_model`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stock_items`
--
ALTER TABLE `stock_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`stock_items_id`) REFERENCES `stock_items` (`id`);

--
-- Constraints for table `product_model`
--
ALTER TABLE `product_model`
  ADD CONSTRAINT `product_model_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  ADD CONSTRAINT `product_model_ibfk_2` FOREIGN KEY (`podcategory_id`) REFERENCES `podcategory` (`id`);

--
-- Constraints for table `stock_items`
--
ALTER TABLE `stock_items`
  ADD CONSTRAINT `stock_items_ibfk_1` FOREIGN KEY (`product_model_id`) REFERENCES `product_model` (`id`),
  ADD CONSTRAINT `stock_items_ibfk_2` FOREIGN KEY (`modification_id`) REFERENCES `modification` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
