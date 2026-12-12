-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 12, 2026 at 02:58 PM
-- Server version: 12.3.4-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u504213041_jab_soft`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `email`, `password`, `created_at`) VALUES
(1, 'jabsoft33@gmail.com', '$2y$10$PdkP6NqTPdiNx6LUI64J3e6DF/V9GpZn6mqqya99cjp9kpSjLSXdW', '2026-10-23 13:22:32');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `client_name` varchar(150) NOT NULL,
  `company_name` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `project_name` varchar(200) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `client_name`, `company_name`, `email`, `phone`, `website`, `project_name`, `status`, `created_at`) VALUES
(1, 'JayDev', 'Cortex Restaurant', 'cortexrestaurantpvtltd@gmail.com', '9196028178', 'https://cortexrestaurant.com/', 'Restaurant Management System', 'Active', '2026-10-23 14:28:56');

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `service` varchar(150) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `status` enum('New','Reviewed','Replied') NOT NULL DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`id`, `name`, `email`, `phone`, `service`, `subject`, `message`, `status`, `created_at`) VALUES
(5, 'Gemma Marshall', 'gemmamarshall811@gmail.com', '3210006828', 'Software Development', 'jabsoft.in on Instagram', 'Hi,\r\n\r\nI took a quick look at jabsoft.in and thought I’d reach out.\r\n\r\nWe recently built a free Instagram report that shows how an account is performing and where it could be in three months. Feel free to run your page through it if you\'re curious where you stand.\r\n\r\nIf you like what you see, our team helps businesses organically grow their Instagram presence with real, targeted followers — 100% manual work, no bots. We\'ve grown over 800 accounts since 2020, and you can try it free for 3 days, with no card needed.\r\n\r\nNot on Instagram yet? We can set up a new profile for you and grow it from the start.\r\n\r\nYou\'ll find the report and the trial here:\r\nhttp://instagrow.business/\r\n\r\nThanks for your time,\r\nGemma\r\n\r\nNot for you? Unsubscribe here and we won\'t contact you again:\r\nhttp://instagrow.business/unsubscribe.php?d=jabsoft.in', 'New', '2026-11-18 05:33:18'),
(6, 'Gemma Marshall', 'gemmamarshall811@gmail.com', '442733037', 'Business Automation', 'Manual Instagram growth for jabsoft.in', 'Hi,\r\n\r\nI took a quick look at jabsoft.in and thought I’d reach out.\r\n\r\nWe recently built a free Instagram report that shows how an account is performing and where it could be in three months. Feel free to run your page through it if you\'re curious where you stand.\r\n\r\nIf you like what you see, our team helps businesses organically grow their Instagram presence with real, targeted followers — 100% manual work, no bots. We\'ve grown over 800 accounts since 2020, and you can try it free for 3 days, with no card needed.\r\n\r\nNot on Instagram yet? We can set up a new profile for you and grow it from the start.\r\n\r\nYou\'ll find the report and the trial here:\r\nhttp://instagrow.business/\r\n\r\nThanks for your time,\r\nGemma\r\n\r\nNot for you? Unsubscribe here and we won\'t contact you again:\r\nhttp://instagrow.business/unsubscribe.php?d=jabsoft.in', 'New', '2026-11-20 18:32:45'),
(7, 'Bilel Labidi', 'labidib41@gmail.com', '+213774268390', 'E-Commerce Solutions', 'Fb', 'Make my money', 'New', '2026-12-06 20:35:54'),
(8, '* * * SCAM SERVICE 24/7: https://myxa.cc/ * * * hs=1b4cef53e0fdc28e2aae35d882e39fe9* ххх*', '2ry~e95v0d4d2y@merepost.com', '519358024054', 'Other', 'd35f2z', 'wui95l', 'New', '2026-12-11 16:43:22'),
(9, '* * * <a href=\"https://myxa.cc/\">SCAM SERVICE 24/7</a> * * * hs=1b4cef53e0fdc28e2aae35d882e39fe9* ххх*', '2ry~e95v0d4d2y@merepost.com', '519358024054', 'Other', 'd35f2z', 'wui95l', 'New', '2026-12-11 16:43:23');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `project_name` varchar(200) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `project_url` varchar(255) DEFAULT NULL,
  `project_image` varchar(255) DEFAULT NULL,
  `status` enum('Planning','In Progress','Completed') NOT NULL DEFAULT 'Planning',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `project_name`, `category`, `description`, `project_url`, `project_image`, `status`, `created_at`) VALUES
(1, 'Cortex Restaurant', 'Website', 'Cortex Restaurant Management System is a web-based restaurant management solution featuring a customer website, Admin Panel, and Staff Panel. It streamlines billing, order processing, menu management, online orders, party booking requests, and daily account tracking. The system provides separate interfaces for administrators and staff to improve operational efficiency, simplify restaurant management, and deliver a better customer experience.', 'https://cortexrestaurant.com/', NULL, 'Completed', '2026-10-23 14:10:37'),
(3, 'Flight Tracking Website', 'Web App', 'A flight-related web experience focused on displaying relevant travel information through a dedicated interface.', 'https://flighttrac.netlify.app/', 'project_7c73000472a5d695502eeccf.png', 'Completed', '2026-10-23 15:23:28'),
(4, 'Travel Website', 'Website', 'A travel-themed website concept showcasing destinations through a visual-first and user-friendly design.', 'https://jamal-hashim.github.io/travel/', 'project_1cdb1759e4ed58d04a788e95.png', 'Completed', '2026-10-23 15:24:21');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `service_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(100) DEFAULT 'fa-solid fa-code',
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `service_name`, `description`, `icon`, `status`, `created_at`) VALUES
(1, 'Website Development', 'Professional, responsive websites that showcase your brand, build trust and help customers find your business online.', 'fa-solid fa-laptop-code', 'Active', '2026-10-23 14:21:56'),
(3, 'Software Development', 'Custom software that helps organize business operations, reduce manual tasks and make everyday work more efficient.', 'fa-solid fa-layer-group', 'Active', '2026-10-23 15:15:50'),
(5, 'Web Applications', 'Interactive web applications with useful features, intuitive interfaces and functionality tailored to your requirements.', 'fa-solid fa-code', 'Active', '2026-10-23 15:16:31'),
(6, 'E-Commerce Solutions', 'Shopping websites that help businesses present products, manage online orders and create a convenient buying experience.', 'fa-solid fa-cart-shopping', 'Active', '2026-10-23 15:17:00'),
(7, 'Business Automation', 'Simplify repetitive tasks and improve workflows with digital systems designed around your business processes.', 'fa-solid fa-gears', 'Active', '2026-10-23 15:17:22'),
(9, 'Maintenance & Support', 'Keep your website and software reliable with updates, bug fixes and improvements as your business requirements evolve.', 'fa-solid fa-screwdriver-wrench', 'Active', '2026-10-23 15:17:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
