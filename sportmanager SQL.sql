-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 23, 2025 at 05:07 PM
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
-- Database: `events`
--

-- --------------------------------------------------------

--
-- Table structure for table `faculty_info`
--

CREATE TABLE `faculty_info` (
  `id` int(3) NOT NULL,
  `empid` varchar(10) NOT NULL,
  `name` varchar(30) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `mobile` bigint(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `event` varchar(20) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty_info`
--

INSERT INTO `faculty_info` (`id`, `empid`, `name`, `gender`, `mobile`, `email`, `event`, `username`, `password`) VALUES
(1, 'FCS004', 'Gomathi', 'female', 9876543211, 'gomathi@gmail.com', 'quiz', 'gomathi', 'gomathi'),
(2, '0987', 'harini', 'female', 9047421019, 'harini@gmail.com', 'paper_presentation', 'harini', '0987'),
(3, 'NU221', 'SASI', 'male', 8220290905, 'sasi@gmail.com', 'coding', 'sasi', '0987');

-- --------------------------------------------------------

--
-- Table structure for table `students_info`
--

CREATE TABLE `students_info` (
  `id` int(4) NOT NULL,
  `name` varchar(50) NOT NULL,
  `rolno` varchar(15) NOT NULL,
  `dob` date NOT NULL,
  `gender` varchar(7) NOT NULL,
  `mobile` bigint(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `department` varchar(20) NOT NULL,
  `event` varchar(20) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(15) NOT NULL,
  `status` varchar(8) NOT NULL,
  `college` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students_info`
--

INSERT INTO `students_info` (`id`, `name`, `rolno`, `dob`, `gender`, `mobile`, `email`, `department`, `event`, `username`, `password`, `status`, `college`) VALUES
(1, 'Dinesh', '2022k1783', '2004-02-14', 'male', 6382426154, 'dhnesh@gmail.com', 'BA English', 'paper_presentation', 'dinesh', 'dhdh', 'approve', 'KARPAGAM'),
(2, 'Ajay', '22003344', '2003-10-22', 'male', 7548823686, 'itsajay720@gmail.com', 'B.Sc Computer Scienc', 'quiz', 'Aju@27', 'Aju272', 'approve', 'ALAGAPPA'),
(3, 'saran', '22003334', '2002-12-12', 'male', 9876543123, 'saran@gmail.com', 'B.Sc Computer Scienc', 'paper_presentation', 'saran', '1243', 'approve', 'Alagappa University'),
(4, 'vishnu', '2222k359', '2004-12-24', 'male', 9047421019, 'vishnuharshini24@gmail.com', 'B.Sc Computer Scienc', 'paper_presentation', 'vishnu', '0987', 'approve', 'KASC'),
(5, 'LOKESH', '2222k2334', '2004-10-28', 'male', 8220290905, 'lokesh@gmail.com', 'B.Sc Computer Scienc', 'coding', 'lokesh', 'lokesh@0987', 'approve', 'KASC'),
(6, 'lijith.p', '2222k2333', '2005-12-04', 'male', 7441356789, 'ligith@gmail.com', 'B.Sc Computer Scienc', 'quiz', 'lij', '123', 'new', 'kpr'),
(7, 'vicky', '2222k357', '2006-12-03', 'male', 8668179948, 'vicky@gmail.com', 'B.Sc Computer Scienc', 'coding', 'vicky', '0987', 'approve', 'KASC'),
(8, 'LOGESH', '2223k2345', '2006-05-12', 'male', 1234567890, 'logesh@gmail.com', 'BA Tamil', 'coding', 'logesh', '0987', 'approve', 'KPR');

-- --------------------------------------------------------

--
-- Table structure for table `timetable`
--

CREATE TABLE `timetable` (
  `id` int(3) NOT NULL,
  `event` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `time` varchar(7) NOT NULL,
  `classno` varchar(5) NOT NULL,
  `status` varchar(7) NOT NULL,
  `first` varchar(20) NOT NULL,
  `second` varchar(20) NOT NULL,
  `third` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timetable`
--

INSERT INTO `timetable` (`id`, `event`, `date`, `time`, `classno`, `status`, `first`, `second`, `third`) VALUES
(1, 'quiz', '2025-02-21', '11AM', '303', 'Update', 'BIT', 'GOBI ARTS', 'SATHY ARTS'),
(2, 'paper_presentation', '2025-02-26', '10am', '303', 'Update', 'BIT', 'RVS', 'KPR'),
(3, 'coding', '2025-02-25', '12.00pm', 'JOBS ', 'new', '', '', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `faculty_info`
--
ALTER TABLE `faculty_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students_info`
--
ALTER TABLE `students_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `timetable`
--
ALTER TABLE `timetable`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `faculty_info`
--
ALTER TABLE `faculty_info`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `students_info`
--
ALTER TABLE `students_info`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `timetable`
--
ALTER TABLE `timetable`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
