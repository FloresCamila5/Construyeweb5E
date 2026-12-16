-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2026 at 06:22 AM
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
-- Database: `tienda_emily`
--

-- --------------------------------------------------------

--
-- Table structure for table `caracteristicas`
--

CREATE TABLE `caracteristicas` (
  `id_car` int(11) NOT NULL,
  `categoria` varchar(20) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `precio_extra` decimal(8,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `caracteristicas`
--

INSERT INTO `caracteristicas` (`id_car`, `categoria`, `nombre`, `precio_extra`) VALUES
(1, 'tamano', 'Pequeña (20 cm)', 20.00),
(2, 'tamano', 'Mediana (35 cm)', 80.00),
(3, 'tamano', 'Grande (50 cm)', 160.00),
(4, 'pelo', 'Liso', 0.00),
(5, 'pelo', 'Ondulado', 20.00),
(6, 'pelo', 'Rizado', 40.00),
(7, 'pelo', 'Trenzas', 45.00),
(8, 'color_pelo', 'Azabache', 0.00),
(9, 'color_pelo', 'Castaño', 10.00),
(10, 'color_pelo', 'Rubio', 10.00),
(11, 'color_pelo', 'Rojo', 15.00),
(12, 'color_pelo', 'Fantasía(rosa,morado,azul)', 35.00),
(13, 'ojos', 'Plastico', 0.00),
(14, 'ojor', 'Boton', 0.00),
(15, 'ojos', 'De cristal', 35.00),
(16, 'ropa', 'Básica', 0.00),
(17, 'ropa', 'Vestido', 45.00),
(18, 'ropa', 'Disfraz', 70.00),
(19, 'ropa', 'Traje de gala', 110.00),
(20, 'accesorio', 'corona', 0.00),
(21, 'accesorio', 'corona con pedreria', 15.00),
(22, 'accesorio', 'chupon plastico', 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `dueña`
--

CREATE TABLE `dueña` (
  `id_admin` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `envio`
--

CREATE TABLE `envio` (
  `id_envio` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `costo` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `envio`
--

INSERT INTO `envio` (`id_envio`, `nombre`, `costo`) VALUES
(1, 'Entrega en persona', 0.00),
(2, 'Local (misma ciudad)', 50.00),
(3, 'Nacional', 120.00);

-- --------------------------------------------------------

--
-- Table structure for table `mensaje_pedido`
--

CREATE TABLE `mensaje_pedido` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `total` decimal(8,2) NOT NULL,
  `resumen` text NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Pendiente',
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mensaje_pedido`
--

INSERT INTO `mensaje_pedido` (`id`, `nombre`, `telefono`, `total`, `resumen`, `estado`, `fecha`) VALUES
(1, 'Joselin', '8800225544', 0.00, '', 'Pendiente', '2026-12-15 23:09:06');

-- --------------------------------------------------------

--
-- Table structure for table `muneca`
--

CREATE TABLE `muneca` (
  `id_muneca` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `imagen` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `muneca`
--

INSERT INTO `muneca` (`id_muneca`, `nombre`, `descripcion`, `precio`, `imagen`) VALUES
(1, 'Muñeca clásica', 'Muñeca de plástico. Cabello lacio, medio largo, oscuro, ojos de plástico. Camisón blanco con encaje y zapatos blancos.', 350.00, 'clasica.jpeg'),
(2, 'Muñeca royal', 'Cuerpo de porcelana articulada. Cabello ondulado, largo, castaño, ojos de vidrio. Vestido amarillo mantequilla. Incluye 3 accesorios.', 550.00, 'royal.jpeg'),
(3, 'Muñeca Me', 'Muñeca de plástico con ojos de vidrio, igual a su dueño. Se necesita descripción exacta o foto por DM.', 450.00, 'me.jpeg'),
(4, 'Baby Doll', 'Silicón y tela, luce como un bebé. Cabello corto, ojos de vidrio. Mameluco blanco. Incluye 2 accesorios.', 400.00, 'baby.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `nombre_cliente` varchar(100) NOT NULL,
  `telefono_cliente` varchar(20) NOT NULL,
  `id_muneca` int(11) NOT NULL,
  `accesorios` int(11) NOT NULL DEFAULT 0,
  `id_envio` int(11) NOT NULL,
  `subtotal` decimal(8,2) NOT NULL,
  `costo_envio` decimal(8,2) NOT NULL,
  `total` decimal(8,2) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Pendiente',
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `total`
--

CREATE TABLE `total` (
  `id_pedido` int(11) NOT NULL,
  `id_car` int(11) NOT NULL,
  `precio_cobrado` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `caracteristicas`
--
ALTER TABLE `caracteristicas`
  ADD PRIMARY KEY (`id_car`);

--
-- Indexes for table `dueña`
--
ALTER TABLE `dueña`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- Indexes for table `envio`
--
ALTER TABLE `envio`
  ADD PRIMARY KEY (`id_envio`);

--
-- Indexes for table `mensaje_pedido`
--
ALTER TABLE `mensaje_pedido`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `muneca`
--
ALTER TABLE `muneca`
  ADD PRIMARY KEY (`id_muneca`);

--
-- Indexes for table `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_muneca` (`id_muneca`),
  ADD KEY `id_envio` (`id_envio`);

--
-- Indexes for table `total`
--
ALTER TABLE `total`
  ADD PRIMARY KEY (`id_pedido`,`id_car`),
  ADD KEY `id_car` (`id_car`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `caracteristicas`
--
ALTER TABLE `caracteristicas`
  MODIFY `id_car` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `dueña`
--
ALTER TABLE `dueña`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `envio`
--
ALTER TABLE `envio`
  MODIFY `id_envio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `mensaje_pedido`
--
ALTER TABLE `mensaje_pedido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `muneca`
--
ALTER TABLE `muneca`
  MODIFY `id_muneca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_muneca`) REFERENCES `muneca` (`id_muneca`),
  ADD CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`);

--
-- Constraints for table `total`
--
ALTER TABLE `total`
  ADD CONSTRAINT `total_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `total_ibfk_2` FOREIGN KEY (`id_car`) REFERENCES `caracteristicas` (`id_car`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
