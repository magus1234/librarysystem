-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307:3307
-- Generation Time: Dec 20, 2026 at 04:36 PM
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
-- Database: `books_new`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `bookid` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `namebook` varchar(200) NOT NULL,
  `categoryid` int(11) NOT NULL,
  `status` varchar(100) NOT NULL,
  `borrowername` varchar(120) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `enddate` date DEFAULT NULL,
  `image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `bookid`, `namebook`, `categoryid`, `status`, `borrowername`, `date`, `enddate`, `image`) VALUES
(1, 'BK-001', 'ดาบพิฆาตอสูร', 1, 'ว่าง', NULL, NULL, NULL, 'image/BK-001.jpg'),
(2, 'BK-002', 'หนังสือสนทนาภาษาอังกฤษ', 2, 'ถูกยืม', 'Mas', '2026-12-16', '2026-12-23', 'image/BK-002.jpg'),
(3, 'BK-003', 'วันพีช', 1, 'ว่าง', NULL, NULL, NULL, 'image/BK-003.jpg'),
(4, 'BK-004', 'พจนานุกรมอังกฤษ-ไทย', 2, 'ว่าง', NULL, NULL, NULL, 'image/BK-004.jpg'),
(5, 'BK-005', 'อาหารไทยเบื้องต้น', 3, 'ว่าง', NULL, NULL, NULL, 'image/BK-005.jpg'),
(6, 'BK-006', 'อาหารคลีน', 3, 'ว่าง', NULL, NULL, NULL, 'image/BK-006.jpg'),
(7, 'BK-007', 'ลูกเป็ดขี้เหร่', 4, 'ถูกยืม', 'Max', '2026-12-20', '2026-12-21', 'image/BK-007.jpg'),
(8, 'BK-008', 'ลูกหมูสามตัว', 4, 'ว่าง', NULL, NULL, NULL, 'image/BK-008.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`) VALUES
(1, 'การ์ตูน'),
(2, 'ภาษาอังกฤษ'),
(3, 'อาหาร'),
(4, 'นิทาน');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_books_categoryid` (`categoryid`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `fk_books_category` FOREIGN KEY (`categoryid`) REFERENCES `category` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
