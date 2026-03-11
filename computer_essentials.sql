-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 11, 2026 at 07:30 AM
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
-- Database: `computer_essentials`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`) VALUES
(1, 'Print', 'https://images.unsplash.com/photo-1612815154858-60aa4c59eaa6?w=800'),
(2, 'Illustration', 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800'),
(3, 'Digital', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=800'),
(4, 'Photography', 'https://images.unsplash.com/photo-1452780212940-6f5c0d14d848?w=800'),
(5, 'Hardware', 'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=800'),
(6, 'Networking', 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=800'),
(7, 'Cybersecurity', 'https://images.unsplash.com/photo-1614064641938-3bbee52942c7?w=800'),
(8, 'Programming', 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=800'),
(9, 'Troubleshooting', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=800');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `category_id`, `title`, `content`, `image`, `created_at`) VALUES
(1, 1, 'High Quality Printers', 'Laser and inkjet printers are essential for professional and home office environments.', 'https://images.unsplash.com/photo-1612815154858-60aa4c59eaa6?w=800', '2026-03-04 06:04:56'),
(2, 1, 'Paper Types for Printing', 'Choosing the right paper improves print quality and durability.', 'https://images.unsplash.com/photo-1586075010923-2dd4570fb338?w=800', '2026-03-04 06:04:56'),
(3, 2, 'Best Graphic Tablets', 'Graphic tablets allow illustrators to create precise digital artwork.', 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800', '2026-03-04 06:04:56'),
(4, 2, 'Vector Illustration Basics', 'Vector tools are essential for scalable design work.', 'https://images.unsplash.com/photo-1572044162444-ad60f128bdea?w=800', '2026-03-04 06:04:56'),
(5, 3, 'Essential Software Tools', 'Software like photo editors and design platforms are key for digital creators.', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=800', '2026-03-04 06:04:56'),
(6, 3, 'Cloud Storage Solutions', 'Cloud storage keeps your digital projects secure and accessible.', 'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=800', '2026-03-04 06:04:56'),
(7, 4, 'DSLR Cameras Explained', 'DSLR cameras provide high-quality photography for professionals.', 'https://images.unsplash.com/photo-1452780212940-6f5c0d14d848?w=800', '2026-03-04 06:04:56'),
(8, 4, 'Lighting Equipment', 'Proper lighting dramatically improves photography results.', 'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=800', '2026-03-04 06:04:56'),
(9, 5, 'What is a CPU?', 'The Central Processing Unit (CPU) is the brain of a computer. It processes instructions from programs by performing basic arithmetic, logic, and control operations. Modern CPUs have multiple cores allowing them to handle several tasks simultaneously. Popular manufacturers include Intel and AMD.', 'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=800', '2026-03-10 22:00:00'),
(10, 5, 'HDD vs SSD', 'Hard Disk Drives (HDD) use spinning magnetic platters to store data, while Solid State Drives (SSD) use flash memory chips. SSDs are significantly faster, more durable, and quieter than HDDs. For most modern computers, an SSD as the primary drive is the recommended choice.', 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800', '2026-03-10 22:10:00'),
(11, 6, 'How the Internet Works', 'The internet is a global network of computers connected using standardized communication protocols. Data is broken into packets and transmitted across routers and switches to reach its destination. DNS translates human-readable addresses like google.com into IP addresses computers understand.', 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=800', '2026-03-10 22:20:00'),
(12, 6, 'Wi-Fi vs Ethernet', 'Wi-Fi provides wireless connectivity and convenience around your home or office. Ethernet uses a physical cable for faster speeds, lower latency, and a more stable connection. For gaming or video streaming, Ethernet is preferred. For mobile browsing, Wi-Fi is more practical.', 'https://images.unsplash.com/photo-1606904825846-647eb07f5be2?w=800', '2026-03-10 22:30:00'),
(13, 7, 'What is Phishing?', 'Phishing is a cyber attack where criminals impersonate legitimate organisations to steal sensitive information such as passwords or credit card numbers. These attacks arrive via email, SMS, or fake websites. Always verify the sender, avoid suspicious links, and never enter credentials on unknown sites.', 'https://images.unsplash.com/photo-1614064641938-3bbee52942c7?w=800', '2026-03-10 22:40:00'),
(14, 7, 'Two-Factor Authentication', 'Two-Factor Authentication (2FA) adds an extra layer of security requiring a second form of verification beyond your password. This is usually a one-time code sent to your phone or generated by an authenticator app. Enable 2FA on all important accounts to significantly reduce the risk of unauthorised access.', 'https://images.unsplash.com/photo-1633265486064-086b219458ec?w=800', '2026-03-10 22:50:00'),
(15, 8, 'Getting Started with Python', 'Python is one of the most beginner-friendly programming languages available. Its clean syntax makes it ideal for those new to coding. Python is used in web development, data science, AI, and automation. Install Python from python.org, open VS Code, and write your first line: print(\"Hello, World!\").', 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=800', '2026-03-10 23:00:00'),
(16, 8, 'What is HTML and CSS?', 'HTML (HyperText Markup Language) defines the structure and content of a web page using elements like headings, paragraphs, and links. CSS (Cascading Style Sheets) controls the visual appearance — colours, fonts, and layout. Together they form the foundation of every website on the internet.', 'https://images.unsplash.com/photo-1621839673705-6617adf9e890?w=800', '2026-03-10 23:10:00'),
(17, 9, 'Why is My Computer Running Slow?', 'A slow computer is often caused by too many startup programs, low RAM, a nearly full hard drive, or malware. Start by restarting your computer, disabling unnecessary startup programs, running a malware scan, and freeing up disk space. Upgrading from an HDD to an SSD is one of the fastest fixes.', 'https://images.unsplash.com/photo-1587202372775-e229f172b9d7?w=800', '2026-03-10 23:20:00'),
(18, 9, 'How to Fix a Frozen Computer', 'If your computer freezes, wait a minute to see if it recovers. If not, press Ctrl + Alt + Delete on Windows or Command + Option + Escape on Mac to force-quit unresponsive apps. If still frozen, hold the power button to shut down. Frequent freezing may point to overheating or failing hardware.', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=800', '2026-03-10 23:30:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
