-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: May 03, 2024 at 11:04 AM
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
-- Database: `sacco`
--

-- --------------------------------------------------------

--
-- Table structure for table `borrowers`
--

CREATE TABLE `borrowers` (
  `id` int(30) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `middlename` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `contact_no` varchar(30) NOT NULL,
  `address` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `tax_id` varchar(50) NOT NULL,
  `member_id` int(30) DEFAULT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `investment_list`
--

CREATE TABLE `investment_list` (
  `id` int(30) NOT NULL,
  `member_id` int(30) NOT NULL,
  `ref_no` varchar(50) NOT NULL,
  `investment_type_id` int(30) NOT NULL,
  `amount` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `investment_types`
--

CREATE TABLE `investment_types` (
  `id` int(30) NOT NULL,
  `investment_name` varchar(100) NOT NULL,
  `min_amount` int(11) NOT NULL,
  `interest_rate` float NOT NULL,
  `months` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `investment_types`
--

INSERT INTO `investment_types` (`id`, `investment_name`, `min_amount`, `interest_rate`, `months`) VALUES
(1, 'Bronze', 10000, 5, 20),
(3, 'Silver', 200000, 7.5, 30),
(4, 'Gold', 1000000, 8, 35);

-- --------------------------------------------------------

--
-- Table structure for table `loan_list`
--

CREATE TABLE `loan_list` (
  `id` int(30) NOT NULL,
  `member_id` int(30) DEFAULT NULL,
  `ref_no` varchar(50) NOT NULL,
  `loan_type_id` int(30) NOT NULL,
  `purpose` text NOT NULL,
  `amount` double NOT NULL,
  `penalty_accrued` float DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0= request, 1= confrimed,2=released,3=complteted,4=denied\r\n',
  `date_released` datetime DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loan_list`
--

INSERT INTO `loan_list` (`id`, `member_id`, `ref_no`, `loan_type_id`, `purpose`, `amount`, `penalty_accrued`, `status`, `date_released`, `date_created`) VALUES
(12, 24, '91684866', 1, 'test', 10000, NULL, 2, '2024-05-02 17:28:33', '2024-05-02 17:28:33');

-- --------------------------------------------------------

--
-- Table structure for table `loan_schedules`
--

CREATE TABLE `loan_schedules` (
  `id` int(30) NOT NULL,
  `loan_id` int(30) NOT NULL,
  `date_due` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loan_schedules`
--

INSERT INTO `loan_schedules` (`id`, `loan_id`, `date_due`) VALUES
(313, 12, '2024-06-02'),
(314, 12, '2024-07-02'),
(315, 12, '2024-08-02'),
(316, 12, '2024-09-02'),
(317, 12, '2024-10-02'),
(318, 12, '2024-11-02'),
(319, 12, '2024-12-02'),
(320, 12, '2025-01-02'),
(321, 12, '2025-02-02'),
(322, 12, '2025-03-02'),
(323, 12, '2025-04-02'),
(324, 12, '2025-05-02'),
(325, 12, '2025-06-02'),
(326, 12, '2025-07-02'),
(327, 12, '2025-08-02'),
(328, 12, '2025-09-02'),
(329, 12, '2025-10-02'),
(330, 12, '2025-11-02'),
(331, 12, '2025-12-02'),
(332, 12, '2026-01-02'),
(333, 12, '2026-02-02'),
(334, 12, '2026-03-02'),
(335, 12, '2026-04-02'),
(336, 12, '2026-05-02'),
(337, 12, '2026-06-02'),
(338, 12, '2026-07-02'),
(339, 12, '2026-08-02'),
(340, 12, '2026-09-02'),
(341, 12, '2026-10-02'),
(342, 12, '2026-11-02'),
(343, 12, '2026-12-02'),
(344, 12, '2027-01-02'),
(345, 12, '2027-02-02'),
(346, 12, '2027-03-02'),
(347, 12, '2027-04-02'),
(348, 12, '2027-05-02');

-- --------------------------------------------------------

--
-- Table structure for table `loan_types`
--

CREATE TABLE `loan_types` (
  `id` int(30) NOT NULL,
  `type_name` text NOT NULL,
  `description` text NOT NULL,
  `min_amount` float NOT NULL,
  `max_amount` float NOT NULL,
  `months` int(11) NOT NULL,
  `interest_percentage` float NOT NULL,
  `penalty_rate` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loan_types`
--

INSERT INTO `loan_types` (`id`, `type_name`, `description`, `min_amount`, `max_amount`, `months`, `interest_percentage`, `penalty_rate`) VALUES
(1, 'Small Business', 'Small Business Loans', 10000, 1000000, 36, 8, 3),
(2, 'Mortgages', 'Mortgages', 50000, 5000000, 24, 5, 2),
(3, 'Personal Loans', 'Personal Loans', 2000, 200000, 27, 6, 2),
(6, 'Silver Loan', 'This is a silver loan', 150000, 10500000, 12, 10, 5);

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `id` int(30) NOT NULL,
  `firstname` varchar(100) DEFAULT NULL,
  `middlename` varchar(100) DEFAULT NULL,
  `lastname` varchar(100) DEFAULT NULL,
  `institution_name` varchar(250) DEFAULT NULL,
  `rep_name` varchar(250) DEFAULT NULL,
  `license_no` varchar(250) DEFAULT NULL,
  `contact_no` varchar(30) NOT NULL,
  `address` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(250) DEFAULT NULL,
  `tax_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=pending, 1=approved',
  `id_front_path` varchar(255) NOT NULL,
  `id_back_path` varchar(255) NOT NULL,
  `profile_pic_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`id`, `firstname`, `middlename`, `lastname`, `institution_name`, `rep_name`, `license_no`, `contact_no`, `address`, `email`, `password`, `tax_id`, `status`, `id_front_path`, `id_back_path`, `profile_pic_path`) VALUES
(24, 'Lennox', NULL, 'Kabo', NULL, NULL, NULL, '0731313123', 'Embakasi, Imara Daima', 'lennox@gmail.com', '12345', 'tx354', 1, 'uploads/', 'uploads/', 'uploads/'),
(27, NULL, NULL, NULL, 'Lennox Kabo', 'kinyanjui', 'lx4456', '0790641866', 'Embakasi, Imara Daima', 'borelennox@gmail.com', '12345', 'tx12', 1, 'uploads/', 'uploads/', 'uploads/');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `article_image_path` varchar(250) NOT NULL,
  `article_title` text NOT NULL,
  `article_content` text NOT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `article_image_path`, `article_title`, `article_content`, `date_created`) VALUES
(3, 'uploads/_0a3a2967-ae5b-4647-9d84-ab54d7c503b2.jpeg', 'Unoma', 'The Don', '2024-04-19 10:58:38'),
(25, 'uploads/sa1.jpeg', 'Welcome', 'Welcome to our marvelous sacco! It is an honor to have you in our pyramid scheme. Be ready to lose all your money to us! Cheers:)', '2024-04-19 11:25:29');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(30) NOT NULL,
  `loan_id` int(30) NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `penalty_amount` double NOT NULL DEFAULT 0,
  `overdue` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=no , 1 = yes',
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `savings_account`
--

CREATE TABLE `savings_account` (
  `id` int(30) NOT NULL,
  `member_id` int(30) NOT NULL,
  `account_no` varchar(50) NOT NULL,
  `balance` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `savings_account`
--

INSERT INTO `savings_account` (`id`, `member_id`, `account_no`, `balance`) VALUES
(7, 24, 'SAV442616', 0),
(8, 27, 'SAV626214', 0);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(30) NOT NULL,
  `account_id` int(30) NOT NULL,
  `type` int(11) NOT NULL COMMENT '1=deposit, 2=withdrawal',
  `amount` double NOT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(30) NOT NULL,
  `name` varchar(200) NOT NULL,
  `contact` text NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(200) NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 2 COMMENT '1=admin , 2 = staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `contact`, `username`, `password`, `type`) VALUES
(1, 'Administrator', '0700000000', 'borelennox@gmail.com', 'admin', 1),
(2, 'Lennox Kabo', '0731313123', 'lexx', '12345', 1),
(3, 'Joan', '0712345678', 'jojo', '123456', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `borrowers`
--
ALTER TABLE `borrowers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_member_id` (`member_id`);

--
-- Indexes for table `investment_list`
--
ALTER TABLE `investment_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inv_member_id` (`member_id`),
  ADD KEY `inv_type` (`investment_type_id`);

--
-- Indexes for table `investment_types`
--
ALTER TABLE `investment_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loan_list`
--
ALTER TABLE `loan_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_loan_member_id` (`member_id`),
  ADD KEY `fk_loan_type_id` (`loan_type_id`);

--
-- Indexes for table `loan_schedules`
--
ALTER TABLE `loan_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_schedule_list_id` (`loan_id`);

--
-- Indexes for table `loan_types`
--
ALTER TABLE `loan_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_loan_id` (`loan_id`);

--
-- Indexes for table `savings_account`
--
ALTER TABLE `savings_account`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_acc_member_id` (`member_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_account_id` (`account_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `borrowers`
--
ALTER TABLE `borrowers`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `investment_list`
--
ALTER TABLE `investment_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `investment_types`
--
ALTER TABLE `investment_types`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `loan_list`
--
ALTER TABLE `loan_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `loan_schedules`
--
ALTER TABLE `loan_schedules`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=349;

--
-- AUTO_INCREMENT for table `loan_types`
--
ALTER TABLE `loan_types`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `savings_account`
--
ALTER TABLE `savings_account`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `borrowers`
--
ALTER TABLE `borrowers`
  ADD CONSTRAINT `fk_member_id` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `investment_list`
--
ALTER TABLE `investment_list`
  ADD CONSTRAINT `inv_member_id` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inv_type` FOREIGN KEY (`investment_type_id`) REFERENCES `investment_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `loan_list`
--
ALTER TABLE `loan_list`
  ADD CONSTRAINT `fk_loan_member_id` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loan_type_id` FOREIGN KEY (`loan_type_id`) REFERENCES `loan_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `loan_schedules`
--
ALTER TABLE `loan_schedules`
  ADD CONSTRAINT `fk_schedule_list_id` FOREIGN KEY (`loan_id`) REFERENCES `loan_list` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_loan_id` FOREIGN KEY (`loan_id`) REFERENCES `loan_list` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `savings_account`
--
ALTER TABLE `savings_account`
  ADD CONSTRAINT `fk_acc_member_id` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_account_id` FOREIGN KEY (`account_id`) REFERENCES `savings_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
