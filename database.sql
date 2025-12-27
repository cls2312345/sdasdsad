-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 24, 2024 at 10:12 PM
-- Server version: 10.3.39-MariaDB-cll-lve
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uhepvszr_test`
--

-- --------------------------------------------------------

--
-- Table structure for table `website_btc_requests`
--

CREATE TABLE `website_btc_requests` (
  `id` int(100) NOT NULL,
  `request_code` varchar(300) NOT NULL,
  `buyer_email` varchar(300) NOT NULL,
  `product_id` varchar(250) NOT NULL,
  `quantity_requested` varchar(250) NOT NULL,
  `total_price_currency` varchar(250) NOT NULL,
  `btc_payment_price` varchar(300) NOT NULL,
  `request_creation_timestamp` varchar(250) NOT NULL,
  `completed` varchar(250) NOT NULL DEFAULT 'no',
  `hash` varchar(400) NOT NULL,
  `continued` varchar(250) NOT NULL DEFAULT 'no',
  `continued_timestamp` varchar(300) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_cashapp_requests`
--

CREATE TABLE `website_cashapp_requests` (
  `id` int(100) NOT NULL,
  `request_code` varchar(250) NOT NULL,
  `buyer_email` varchar(300) NOT NULL,
  `product_id` varchar(250) NOT NULL,
  `quantity_requested` varchar(250) NOT NULL,
  `total_price_currency` varchar(250) NOT NULL,
  `request_creation_timestamp` varchar(300) NOT NULL,
  `sellix_uniqid` varchar(500) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_chats`
--

CREATE TABLE `website_chats` (
  `id` int(100) NOT NULL,
  `chat_id` varchar(300) NOT NULL,
  `creation_timestamp` varchar(300) NOT NULL,
  `last_update_timestamp` varchar(300) NOT NULL,
  `closed` varchar(100) NOT NULL DEFAULT 'no',
  `expired` varchar(100) NOT NULL DEFAULT 'no',
  `message_read` varchar(100) NOT NULL DEFAULT 'no'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_info`
--

CREATE TABLE `website_info` (
  `id` int(5) NOT NULL,
  `site_name` varchar(65) NOT NULL,
  `paypal_email` varchar(65) NOT NULL,
  `site_url` varchar(65) NOT NULL,
  `admin_email` varchar(100) NOT NULL,
  `admin_password` varchar(300) NOT NULL,
  `favicon_link` varchar(200) NOT NULL,
  `background_color` varchar(25) NOT NULL,
  `button_color` varchar(25) NOT NULL,
  `stripe_public_key` varchar(250) NOT NULL,
  `stripe_private_key` varchar(250) NOT NULL,
  `bitcoin_address` varchar(250) NOT NULL,
  `cashapp_api` varchar(400) NOT NULL,
  `paypal_active` varchar(100) NOT NULL,
  `stripe_active` varchar(100) NOT NULL,
  `cashapp_active` varchar(250) NOT NULL,
  `bitcoin_active` varchar(100) NOT NULL,
  `smtp_host_name` varchar(250) NOT NULL,
  `smtp_username` varchar(250) NOT NULL,
  `smtp_password` varchar(250) NOT NULL,
  `smtp_port` varchar(250) NOT NULL,
  `smtp_active` varchar(100) NOT NULL,
  `logo_image_active` varchar(250) NOT NULL DEFAULT 'no',
  `logo_link` varchar(250) NOT NULL,
  `discord_webhook_active` varchar(250) NOT NULL,
  `discord_webhook` varchar(500) NOT NULL,
  `sec_code` varchar(250) NOT NULL DEFAULT 'none',
  `live_chat_online` varchar(100) NOT NULL,
  `live_chat_check_timestamp` varchar(250) NOT NULL,
  `style_file` varchar(200) NOT NULL DEFAULT 'default.php'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `website_info`
--

INSERT INTO `website_info` (`id`, `site_name`, `paypal_email`, `site_url`, `admin_email`, `admin_password`, `favicon_link`, `background_color`, `button_color`, `stripe_public_key`, `stripe_private_key`, `bitcoin_address`, `cashapp_api`, `paypal_active`, `stripe_active`, `cashapp_active`, `bitcoin_active`, `smtp_host_name`, `smtp_username`, `smtp_password`, `smtp_port`, `smtp_active`, `logo_image_active`, `logo_link`, `discord_webhook_active`, `discord_webhook`, `sec_code`, `live_chat_online`, `live_chat_check_timestamp`, `style_file`) VALUES
(1, 'Website Name', 'paypal@example.com', 'example.com', 'admin@example.com', '5f4dcc3b5aa765d61d8327deb882cf99', 'assets/favicon/favicon.ico', '#ffda49', '#5856d5', 'Stripe Public Key', 'Stripe Private Key', 'Bitcoin Address', 'Sellix API Key', 'no', 'no', 'no', 'no', 'mail.example.com', 'admin@example.com', 'password', '587', 'no', 'no', 'assets/logo/logo.png', 'no', 'Discord Webhook Link', 'kfvM8R6Zq7DN3Wqj', 'no', '0', 'Default.php');

-- --------------------------------------------------------

--
-- Table structure for table `website_orders`
--

CREATE TABLE `website_orders` (
  `id` int(10) NOT NULL,
  `timestamp` varchar(250) NOT NULL DEFAULT '',
  `product_id` varchar(65) NOT NULL,
  `order_code` varchar(65) NOT NULL,
  `buyer_email` varchar(100) NOT NULL,
  `order_total` varchar(10) NOT NULL,
  `payment_method` varchar(100) NOT NULL,
  `quantity_purchased` varchar(250) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_products`
--

CREATE TABLE `website_products` (
  `product_id` int(25) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(900) NOT NULL,
  `price` varchar(10) NOT NULL,
  `creation_timestamp` timestamp(6) NOT NULL DEFAULT current_timestamp(6),
  `active` varchar(25) NOT NULL DEFAULT 'yes',
  `deleted` varchar(25) NOT NULL DEFAULT 'no',
  `image_url` varchar(250) NOT NULL,
  `product_type` varchar(100) NOT NULL DEFAULT 'download',
  `download_file_name` varchar(250) NOT NULL DEFAULT 'none',
  `min_quantity` int(100) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_reviews`
--

CREATE TABLE `website_reviews` (
  `id` int(10) NOT NULL,
  `review_code` varchar(250) NOT NULL,
  `status` varchar(250) NOT NULL DEFAULT 'not_reviewed',
  `deleted` varchar(250) NOT NULL DEFAULT 'no',
  `order_code` varchar(250) NOT NULL,
  `stars` varchar(250) NOT NULL,
  `text` varchar(1000) NOT NULL,
  `creation_timestamp` varchar(250) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `website_btc_requests`
--
ALTER TABLE `website_btc_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `website_cashapp_requests`
--
ALTER TABLE `website_cashapp_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `website_chats`
--
ALTER TABLE `website_chats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `website_info`
--
ALTER TABLE `website_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `website_orders`
--
ALTER TABLE `website_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `website_products`
--
ALTER TABLE `website_products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `website_reviews`
--
ALTER TABLE `website_reviews`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `website_btc_requests`
--
ALTER TABLE `website_btc_requests`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_cashapp_requests`
--
ALTER TABLE `website_cashapp_requests`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_chats`
--
ALTER TABLE `website_chats`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_info`
--
ALTER TABLE `website_info`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `website_orders`
--
ALTER TABLE `website_orders`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_reviews`
--
ALTER TABLE `website_reviews`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
