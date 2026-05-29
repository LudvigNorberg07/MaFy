-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Värd: 127.0.0.1
-- Tid vid skapande: 29 maj 2026 kl 12:51
-- Serverversion: 10.4.32-MariaDB
-- PHP-version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databas: `maphy`
--

-- --------------------------------------------------------

--
-- Tabellstruktur `chat`
--

CREATE TABLE `chat` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `chatname` varchar(40) NOT NULL,
  `uploaded` timestamp NOT NULL DEFAULT current_timestamp(),
  `rating` int(11) NOT NULL DEFAULT 0,
  `MaPhy` enum('Maths','Physics') NOT NULL,
  `description` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumpning av Data i tabell `chat`
--

INSERT INTO `chat` (`id`, `userid`, `chatname`, `uploaded`, `rating`, `MaPhy`, `description`) VALUES
(1, 1, 'Test', '2026-05-08 08:16:30', 0, 'Maths', 'Jag är en person som har lite frågor om mattematik'),
(2, 1, 'Test2', '2026-05-08 08:17:59', 0, 'Physics', 'Jag är en person som har lite frågor om fysik'),
(3, 1, 'Testar testar', '2026-05-19 13:04:21', 0, 'Maths', 'JAg vill testa att skapa någonting');

-- --------------------------------------------------------

--
-- Tabellstruktur `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `Uploaded` timestamp NOT NULL DEFAULT current_timestamp(),
  `Rating` int(11) NOT NULL DEFAULT 0,
  `chatid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumpning av Data i tabell `messages`
--

INSERT INTO `messages` (`id`, `userid`, `message`, `Uploaded`, `Rating`, `chatid`) VALUES
(1, 1, 'Hej, Jag vill testa att skicka ett medelande', '2026-05-08 08:34:05', 0, 1),
(2, 1, 'Du är sämst om du behöver testa saker. >:(', '2026-05-08 09:25:14', 0, 1),
(4, 1, 'hej', '2026-05-08 09:58:28', 0, 1),
(5, 13, 'då', '2026-05-08 09:59:56', 0, 1),
(7, 1, 'Tjenare', '2026-05-08 10:27:48', 0, 1),
(8, 1, 'Tjenare', '2026-05-08 10:28:47', 0, 1),
(9, 1, 'Tjenare', '2026-05-08 10:33:28', 0, 1),
(10, 1, 'tjenare', '2026-05-08 10:35:39', 0, 1),
(11, 1, 'tjenare', '2026-05-08 10:38:37', 0, 1),
(12, 1, 'tjenare', '2026-05-08 11:28:40', 0, 1),
(13, 1, 'tjenare', '2026-05-12 10:56:58', 0, 1),
(14, 1, 'tjenare', '2026-05-12 11:01:41', 0, 1),
(15, 1, 'tjenare', '2026-05-12 11:02:17', 0, 1),
(16, 1, 'tjenare', '2026-05-12 11:05:32', 0, 1),
(17, 1, 'hej', '2026-05-12 11:05:40', 0, 1),
(18, 1, 'DU är dum i huvudet', '2026-05-12 11:05:53', 0, 1),
(19, 1, 'Nej du är dum i huvudet', '2026-05-12 11:06:08', 0, 1),
(20, 1, 'tjenare', '2026-05-12 11:06:24', 0, 1),
(21, 1, 'Badjs', '2026-05-12 11:10:16', 0, 1),
(22, 1, 'Prutt', '2026-05-12 11:11:24', 0, 2),
(23, 1, 'Tjenare', '2026-05-12 11:24:44', 0, 1),
(24, 1, 'Finns det någon annan är jag som älskar femboys', '2026-05-12 11:25:06', 0, 1),
(25, 1, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean mollis tristique feugiat. Suspendisse ornare luctus euismod. Aenean gravida varius tellus, id mollis orci accumsan ut. In scelerisque interdum ipsum vitae molestie. Vestibulum posuere commodo egestas. Nulla tincidunt sed tellus vitae molestie. Maecenas quam mauris, scelerisque eget quam ac, finibus vestibulum tortor. Praesent et fringilla ex. Etiam volutpat lacus quis risus efficitur, ac tincidunt augue eleifend. Maecenas eu purus ut diam rhoncus aliquam sed vitae orci. Sed lobortis convallis justo id hendrerit. Vestibulum mattis sagittis eleifend.  In vestibulum metus vel nibh semper, sed dapibus diam auctor. Proin condimentum varius risus, vitae sagittis enim faucibus vel. Vivamus lobortis dolor a mattis congue. Donec odio erat, varius et mollis vel, fermentum eget erat. Ut non est id turpis ultricies vulputate vel et dolor. Ut rhoncus orci ut diam placerat laoreet. Donec vitae massa at justo egestas fermentum congue pla', '2026-05-12 11:25:37', 0, 1),
(26, 1, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean mollis tristique feugiat. Suspendisse ornare luctus euismod. Aenean gravida varius tellus, id mollis orci accumsan ut. In scelerisque interdum ipsum vitae molestie. Vestibulum posuere commodo egestas. Nulla tincidunt sed tellus vitae molestie. Maecenas quam mauris, scelerisque eget quam ac, finibus vestibulum tortor. Praesent et fringilla ex. Etiam volutpat lacus quis risus efficitur, ac tincidunt augue eleifend. Maecenas eu purus ut diam rhoncus aliquam sed vitae orci. Sed lobortis convallis justo id hendrerit. Vestibulum mattis sagittis eleifend.  In vestibulum metus vel nibh semper, sed dapibus diam auctor. Proin condimentum varius risus, vitae sagittis enim faucibus vel. Vivamus lobortis dolor a mattis congue. Donec odio erat, varius et mollis vel, fermentum eget erat. Ut non est id turpis ultricies vulputate vel et dolor. Ut rhoncus orci ut diam placerat laoreet. Donec vitae massa at justo egestas fermentum congue pla', '2026-05-12 11:25:47', 0, 1),
(27, 1, 'Hej', '2026-05-12 11:38:58', 0, 1),
(28, 1, 'då', '2026-05-12 11:50:02', 0, 1),
(29, 1, 'hej', '2026-05-12 11:51:45', 0, 1),
(30, 1, 'Test', '2026-05-12 11:55:23', 0, 1),
(31, 1, 'Hallo', '2026-05-12 11:55:31', 0, 1),
(32, 1, 'Hej', '2026-05-12 11:55:36', 0, 1),
(33, 1, 'Nej', '2026-05-12 11:55:44', 0, 2),
(34, 1, 'Hallo', '2026-05-12 11:55:52', 0, 2),
(35, 1, '????', '2026-05-12 11:56:16', 0, 1),
(36, 1, 'Hallo', '2026-05-12 11:58:48', 0, 1),
(37, 1, 'NEJ', '2026-05-12 11:59:51', 0, 2),
(38, 1, 'Tjenare', '2026-05-12 11:59:59', 0, 2),
(39, 1, 'Hej', '2026-05-12 12:13:08', 0, 1),
(40, 1, 'Hallå', '2026-05-12 12:14:39', 0, 2),
(41, 1, 'Nej', '2026-05-12 12:14:45', 0, 2),
(42, 1, 'Fuk', '2026-05-12 12:14:53', 0, 2),
(43, 1, 'Ful', '2026-05-12 12:14:57', 0, 2),
(44, 1, 'Full*', '2026-05-12 12:15:06', 0, 2),
(45, 1, 'Test', '2026-05-12 12:18:55', 0, 2),
(46, 1, 'Test', '2026-05-12 12:20:05', 0, 2),
(47, 1, 'Test', '2026-05-12 12:20:13', 0, 2),
(48, 1, 'tesdt', '2026-05-12 12:20:14', 0, 2),
(49, 1, 'Jag skirver', '2026-05-12 12:20:17', 0, 2),
(50, 1, 'Utan att behöva klicka', '2026-05-12 12:20:20', 0, 2),
(51, 1, 'Hej', '2026-05-12 12:23:34', 0, 2),
(52, 1, 'haj', '2026-05-12 12:23:39', 0, 2),
(53, 1, 'Hallo', '2026-05-12 12:26:54', 0, 2),
(54, 1, 'test', '2026-05-12 12:28:45', 0, 2),
(55, 1, 'jhgjhhgf', '2026-05-12 12:32:09', 0, 2),
(56, 1, 'hgfs', '2026-05-12 12:37:47', 0, 1),
(57, 1, 'jgkjg', '2026-05-12 12:45:51', 0, 1),
(58, 1, 'Test', '2026-05-12 12:48:11', 0, 1),
(59, 1, 'Test', '2026-05-12 12:48:13', 0, 1),
(60, 1, 'Igen', '2026-05-12 12:48:15', 0, 1),
(61, 1, 'Nu fungerar det', '2026-05-12 12:48:17', 0, 1),
(62, 1, 'Test', '2026-05-12 12:48:56', 0, 1),
(63, 1, 'Test', '2026-05-12 12:49:20', 0, 1),
(64, 1, 'Detta bevisar att det fungerar', '2026-05-12 12:59:42', 0, 2),
(65, 1, 'Jag tycker att detta inlägg är väldigt kränkande och jag kommer att anmäla diog', '2026-05-12 13:00:08', 0, 2),
(66, 1, 'Hej', '2026-05-13 07:29:31', 0, 1),
(67, 1, 'Hej', '2026-05-13 07:29:46', 0, 2),
(68, 13, 'Tjenare', '2026-05-13 07:30:42', 0, 1),
(69, 13, 'Jag vill tillbaka', '2026-05-13 07:33:42', 0, 1),
(70, 1, 'Hej', '2026-05-13 18:33:43', 0, 1),
(71, 1, 'wow', '2026-05-19 10:51:05', 0, 2),
(76, 1, 'Hallå hallå', '2026-05-27 11:01:15', 0, 2),
(77, 1, 'jag är inte blå!', '2026-05-27 11:01:31', 0, 2);

-- --------------------------------------------------------

--
-- Tabellstruktur `ratings`
--

CREATE TABLE `ratings` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `chatid` int(11) NOT NULL,
  `rating` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumpning av Data i tabell `ratings`
--

INSERT INTO `ratings` (`id`, `userid`, `chatid`, `rating`) VALUES
(3, 13, 1, 1),
(4, 1, 1, 1),
(5, 14, 1, -1),
(6, 1, 2, -1),
(7, 1, 3, 1),
(8, 1, 13, 1);

-- --------------------------------------------------------

--
-- Tabellstruktur `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(30) NOT NULL,
  `mail` varchar(100) NOT NULL,
  `address` varchar(40) NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `userlevel` int(11) NOT NULL DEFAULT 10
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumpning av Data i tabell `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `name`, `mail`, `address`, `created`, `userlevel`) VALUES
(1, 'Ludde', 'e99a18c428cb38d5f260853678922e03', 'Ludvig', 'ludnor23@utb.karlskoga.se', 'Österbrovägen 21', '2026-04-24 09:23:00', 10),
(13, 'Hej', 'e99a18c428cb38d5f260853678922e03', 'Ludvig Norberg', 'hej@gmail.com', '', '2026-05-05 10:34:15', 10),
(14, 'då', 'e99a18c428cb38d5f260853678922e03', 'Hej', 'abc123@gmail.com', '', '2026-05-26 11:51:43', 10);

--
-- Index för dumpade tabeller
--

--
-- Index för tabell `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`id`);

--
-- Index för tabell `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Index för tabell `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`);

--
-- Index för tabell `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT för dumpade tabeller
--

--
-- AUTO_INCREMENT för tabell `chat`
--
ALTER TABLE `chat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT för tabell `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT för tabell `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT för tabell `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
