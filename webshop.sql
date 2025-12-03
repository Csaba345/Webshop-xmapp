-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2025. Dec 03. 11:03
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `webshop`
--
CREATE DATABASE IF NOT EXISTS `webshop` DEFAULT CHARACTER SET utf8 COLLATE utf8_hungarian_ci;
USE `webshop`;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `rendelés`
--

DROP TABLE IF EXISTS `rendelés`;
CREATE TABLE IF NOT EXISTS `rendelés` (
  `termek_id` int(11) NOT NULL AUTO_INCREMENT,
  `datum` date NOT NULL,
  `fizetes_mod` varchar(32) NOT NULL,
  `vasarlo_id` int(11) NOT NULL,
  `rendeles_id` int(11) NOT NULL,
  PRIMARY KEY (`termek_id`),
  KEY `rendelés_ibfk_1` (`vasarlo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `termék`
--

DROP TABLE IF EXISTS `termék`;
CREATE TABLE IF NOT EXISTS `termék` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nev` varchar(32) NOT NULL,
  `kategória` varchar(32) NOT NULL,
  `ar` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ar_id` (`ar`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `vásárló`
--

DROP TABLE IF EXISTS `vásárló`;
CREATE TABLE IF NOT EXISTS `vásárló` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nev` varchar(32) NOT NULL,
  `e-mail` varchar(32) NOT NULL,
  `cím` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `rendelés`
--
ALTER TABLE `rendelés`
  ADD CONSTRAINT `rendelés_ibfk_1` FOREIGN KEY (`vasarlo_id`) REFERENCES `vásárló` (`id`);

--
-- Megkötések a táblához `termék`
--
ALTER TABLE `termék`
  ADD CONSTRAINT `termék_ibfk_1` FOREIGN KEY (`id`) REFERENCES `rendelés` (`termek_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
