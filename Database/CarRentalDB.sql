-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th5 02, 2026 lúc 05:44 AM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `CarRentalDB`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Bookings`
--

CREATE TABLE `Bookings` (
  `Id` int(11) NOT NULL,
  `CustomerName` varchar(255) NOT NULL,
  `PhoneNumber` varchar(20) NOT NULL,
  `PickupLocation` varchar(255) DEFAULT NULL,
  `PickupDate` datetime NOT NULL,
  `ReturnDate` datetime NOT NULL,
  `Message` text DEFAULT NULL,
  `Status` int(11) DEFAULT 0,
  `CreatedAt` datetime DEFAULT current_timestamp(),
  `CarId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `Bookings`
--

INSERT INTO `Bookings` (`Id`, `CustomerName`, `PhoneNumber`, `PickupLocation`, `PickupDate`, `ReturnDate`, `Message`, `Status`, `CreatedAt`, `CarId`) VALUES
(1, 'Nguyễn Văn A', '0901234567', 'Vinh, Nghệ An', '2026-05-01 08:00:00', '2026-05-05 17:00:00', NULL, 0, '2026-04-30 01:00:48', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Cars`
--

CREATE TABLE `Cars` (
  `Id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Brand` varchar(100) DEFAULT NULL,
  `PricePerDay` decimal(18,2) NOT NULL,
  `ImageUrl` varchar(255) DEFAULT NULL,
  `Seats` int(11) DEFAULT 5,
  `Transmission` varchar(50) DEFAULT NULL,
  `Fuel` varchar(50) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `IsAvailable` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `Cars`
--

INSERT INTO `Cars` (`Id`, `Name`, `Brand`, `PricePerDay`, `ImageUrl`, `Seats`, `Transmission`, `Fuel`, `Description`, `IsAvailable`) VALUES
(1, 'Mercedes Grand Sedane', NULL, 1200000.00, '/images/car-1.jpg', 5, NULL, NULL, NULL, 1),
(2, 'Range Rover Sport', 'Land Rover', 2500000.00, '/images/car-2.jpg', 5, 'Tự động', 'Xăng', NULL, 1),
(3, 'Chevrolet Camaro', 'Chevrolet', 1800000.00, '/images/car-3.jpg', 5, 'Số sàn', 'Xăng', NULL, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Contacts`
--

CREATE TABLE `Contacts` (
  `Id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Subject` varchar(255) DEFAULT NULL,
  `Message` text NOT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Posts`
--

CREATE TABLE `Posts` (
  `Id` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Content` longtext NOT NULL,
  `ImageUrl` varchar(255) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `Bookings`
--
ALTER TABLE `Bookings`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_Booking_Car` (`CarId`);

--
-- Chỉ mục cho bảng `Cars`
--
ALTER TABLE `Cars`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `Contacts`
--
ALTER TABLE `Contacts`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `Posts`
--
ALTER TABLE `Posts`
  ADD PRIMARY KEY (`Id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `Bookings`
--
ALTER TABLE `Bookings`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `Cars`
--
ALTER TABLE `Cars`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `Contacts`
--
ALTER TABLE `Contacts`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `Posts`
--
ALTER TABLE `Posts`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `Bookings`
--
ALTER TABLE `Bookings`
  ADD CONSTRAINT `FK_Booking_Car` FOREIGN KEY (`CarId`) REFERENCES `Cars` (`Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
