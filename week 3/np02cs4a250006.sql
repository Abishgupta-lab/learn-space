-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 18, 2026 at 03:34 PM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np02cs4a250006`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `level_id` int(11) NOT NULL,
  `duration_weeks` int(11) NOT NULL
) ;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `title`, `description`, `image`, `alt_text`, `level_id`, `duration_weeks`) VALUES
(1, 'Web Development Basics', 'Learn the fundamentals of building websites.', 'images/web-development.jpg', 'Web development course', 1, 6),
(2, 'Python Programming', 'Learn programming concepts using Python.', 'images/python.jpg', 'Python programming course', 1, 4),
(3, 'Database Management', 'Understand databases, tables, relationships and SQL.', 'images/database.jpg', 'Database management course', 2, 5),
(4, 'Advanced Web Design', 'Explore advanced website design concepts and techniques.', 'images/advanced-web-design.jpg', 'Advanced web design course', 3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `course_levels`
--

CREATE TABLE `course_levels` (
  `level_id` int(11) NOT NULL,
  `level_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `course_levels`
--

INSERT INTO `course_levels` (`level_id`, `level_name`) VALUES
(3, 'Advanced'),
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_resource_details`
-- (See below for the actual view)
--
CREATE TABLE `course_resource_details` (
`course_id` int(11)
,`course_name` varchar(150)
,`level_name` varchar(50)
,`duration_weeks` int(11)
,`resource_id` int(11)
,`resource_title` varchar(150)
,`resource_type` varchar(60)
);

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `resource_id` int(11) NOT NULL,
  `course_id` int(11) DEFAULT NULL,
  `type_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `resource_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`resource_id`, `course_id`, `type_id`, `title`, `description`, `resource_url`, `created_at`) VALUES
(1, 1, 1, 'HTML and CSS Study Notes', 'Revision notes covering basic HTML and CSS.', NULL, '2026-12-13 07:43:37'),
(2, 1, 2, 'Website Basics Practice Questions', 'Questions to test HTML and CSS knowledge.', NULL, '2026-12-13 07:43:37'),
(3, 2, 3, 'Python Beginner Learning Material', 'Online learning material for Python beginners.', NULL, '2026-12-13 07:43:37'),
(4, 2, 4, 'Introduction to Python Video', 'A video resource introducing Python programming.', NULL, '2026-12-13 07:43:37'),
(5, 3, 1, 'SQL and Database Study Notes', 'Notes about tables, keys and SQL queries.', NULL, '2026-12-13 07:43:37'),
(6, 3, 2, 'SQL Practice Questions', 'Practice questions for database and SQL topics.', NULL, '2026-12-13 07:43:37');

-- --------------------------------------------------------

--
-- Table structure for table `resource_types`
--

CREATE TABLE `resource_types` (
  `type_id` int(11) NOT NULL,
  `type_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `resource_types`
--

INSERT INTO `resource_types` (`type_id`, `type_name`) VALUES
(5, 'Audio'),
(3, 'Online Learning'),
(2, 'Practice Questions'),
(1, 'Study Notes'),
(4, 'Video');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `fk_courses_level` (`level_id`);

--
-- Indexes for table `course_levels`
--
ALTER TABLE `course_levels`
  ADD PRIMARY KEY (`level_id`),
  ADD UNIQUE KEY `level_name` (`level_name`);

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`resource_id`),
  ADD KEY `fk_resources_course` (`course_id`),
  ADD KEY `fk_resources_type` (`type_id`);

--
-- Indexes for table `resource_types`
--
ALTER TABLE `resource_types`
  ADD PRIMARY KEY (`type_id`),
  ADD UNIQUE KEY `type_name` (`type_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_levels`
--
ALTER TABLE `course_levels`
  MODIFY `level_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `resource_types`
--
ALTER TABLE `resource_types`
  MODIFY `type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

-- --------------------------------------------------------

--
-- Structure for view `course_resource_details`
--
DROP TABLE IF EXISTS `course_resource_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np02cs4a250006`@`localhost` SQL SECURITY DEFINER VIEW `course_resource_details`  AS SELECT `c`.`course_id` AS `course_id`, `c`.`title` AS `course_name`, `cl`.`level_name` AS `level_name`, `c`.`duration_weeks` AS `duration_weeks`, `r`.`resource_id` AS `resource_id`, `r`.`title` AS `resource_title`, `rt`.`type_name` AS `resource_type` FROM (((`courses` `c` join `course_levels` `cl` on(`c`.`level_id` = `cl`.`level_id`)) left join `resources` `r` on(`c`.`course_id` = `r`.`course_id`)) left join `resource_types` `rt` on(`r`.`type_id` = `rt`.`type_id`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `fk_courses_level` FOREIGN KEY (`level_id`) REFERENCES `course_levels` (`level_id`);

--
-- Constraints for table `resources`
--
ALTER TABLE `resources`
  ADD CONSTRAINT `fk_resources_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_resources_type` FOREIGN KEY (`type_id`) REFERENCES `resource_types` (`type_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
