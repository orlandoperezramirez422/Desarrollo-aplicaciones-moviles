/*
 Navicat Premium Data Transfer

 Source Server         : smartvalet
 Source Server Type    : MariaDB
 Source Server Version : 120303 (12.3.3-MariaDB)
 Source Host           : localhost:3307
 Source Schema         : valet_parking

 Target Server Type    : MariaDB
 Target Server Version : 120303 (12.3.3-MariaDB)
 File Encoding         : 65001

 Date: 09/09/2026 00:15:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for acomodadores_valet
-- ----------------------------
DROP TABLE IF EXISTS `acomodadores_valet`;
CREATE TABLE `acomodadores_valet`  (
  `id_acomodador` int(11) NOT NULL,
  `fk_establecimiento` int(11) NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `numero_gafete` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `estatus_turno` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_acomodador`) USING BTREE,
  INDEX `fk_acomodador_establecimiento`(`fk_establecimiento`) USING BTREE,
  CONSTRAINT `fk_acomodador_establecimiento` FOREIGN KEY (`fk_establecimiento`) REFERENCES `establecimiento_nodos` (`id_establecimiento`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of acomodadores_valet
-- ----------------------------

-- ----------------------------
-- Table structure for boletos_valet
-- ----------------------------
DROP TABLE IF EXISTS `boletos_valet`;
CREATE TABLE `boletos_valet`  (
  `id_boleto` int(11) NOT NULL,
  `fk_cajon` int(11) NOT NULL,
  `fk_acomodador` int(11) NOT NULL,
  `fk_categoria` int(11) NOT NULL,
  `placas` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `marca_modelo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `color` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `hora_recepcion` datetime NOT NULL,
  `hora_entrega` datetime NULL DEFAULT NULL,
  `estatus` enum('activo','solicitado','en_transito','entregado','cancelado') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_boleto`) USING BTREE,
  INDEX `fk_boleto_cajon`(`fk_cajon`) USING BTREE,
  INDEX `fk_boleto_acomodador`(`fk_acomodador`) USING BTREE,
  INDEX `fk_boleto_categoria`(`fk_categoria`) USING BTREE,
  CONSTRAINT `fk_boleto_acomodador` FOREIGN KEY (`fk_acomodador`) REFERENCES `acomodadores_valet` (`id_acomodador`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_boleto_cajon` FOREIGN KEY (`fk_cajon`) REFERENCES `cajones_posiciones` (`id_cajon`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_boleto_categoria` FOREIGN KEY (`fk_categoria`) REFERENCES `categoria_vehiculo` (`id_categoria`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of boletos_valet
-- ----------------------------

-- ----------------------------
-- Table structure for cajones_posiciones
-- ----------------------------
DROP TABLE IF EXISTS `cajones_posiciones`;
CREATE TABLE `cajones_posiciones`  (
  `id_cajon` int(11) NOT NULL,
  `fk_seccion` int(11) NOT NULL,
  `numero_posicion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `estado` enum('disponible','ocupado','reservado','mantenimiento') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_cajon`) USING BTREE,
  INDEX `fk_seccion`(`fk_seccion`) USING BTREE,
  CONSTRAINT `fk_cajon_seccion` FOREIGN KEY (`fk_seccion`) REFERENCES `secciones_estacionamiento` (`id_seccion`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cajones_posiciones
-- ----------------------------

-- ----------------------------
-- Table structure for categoria_vehiculo
-- ----------------------------
DROP TABLE IF EXISTS `categoria_vehiculo`;
CREATE TABLE `categoria_vehiculo`  (
  `id_categoria` int(11) NOT NULL,
  `tipo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tarifa_base` decimal(10, 2) NOT NULL,
  `recargo_especial` decimal(10, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id_categoria`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categoria_vehiculo
-- ----------------------------

-- ----------------------------
-- Table structure for cobros_servicio
-- ----------------------------
DROP TABLE IF EXISTS `cobros_servicio`;
CREATE TABLE `cobros_servicio`  (
  `id_cobro` int(11) NOT NULL,
  `fk_boleto` int(11) NOT NULL,
  `monto_tarifa` decimal(10, 2) NOT NULL,
  `monto_propina` decimal(10, 2) NULL DEFAULT NULL,
  `total_pagado` decimal(10, 2) NOT NULL,
  `metodo_pago` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_hora_pago` datetime NOT NULL,
  PRIMARY KEY (`id_cobro`) USING BTREE,
  INDEX `fk_cobro_boleto`(`fk_boleto`) USING BTREE,
  CONSTRAINT `fk_cobro_boleto` FOREIGN KEY (`fk_boleto`) REFERENCES `boletos_valet` (`id_boleto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cobros_servicio
-- ----------------------------

-- ----------------------------
-- Table structure for establecimiento_nodos
-- ----------------------------
DROP TABLE IF EXISTS `establecimiento_nodos`;
CREATE TABLE `establecimiento_nodos`  (
  `id_establecimiento` int(11) NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `direccion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` int(15) NULL DEFAULT NULL,
  `capacidad_total` int(11) NOT NULL,
  PRIMARY KEY (`id_establecimiento`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of establecimiento_nodos
-- ----------------------------

-- ----------------------------
-- Table structure for inventario_danos_previos
-- ----------------------------
DROP TABLE IF EXISTS `inventario_danos_previos`;
CREATE TABLE `inventario_danos_previos`  (
  `id_dano` int(11) NOT NULL,
  `fk_boleto` int(11) NOT NULL,
  `zona_auto` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rayon_o_golpe_detectado` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `foto_evidencia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_dano`) USING BTREE,
  INDEX `fk_dano_boleto`(`fk_boleto`) USING BTREE,
  CONSTRAINT `fk_dano_boleto` FOREIGN KEY (`fk_boleto`) REFERENCES `boletos_valet` (`id_boleto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of inventario_danos_previos
-- ----------------------------

-- ----------------------------
-- Table structure for secciones_estacionamiento
-- ----------------------------
DROP TABLE IF EXISTS `secciones_estacionamiento`;
CREATE TABLE `secciones_estacionamiento`  (
  `id_seccion` int(11) NOT NULL,
  `fk_establecimiento` int(11) NOT NULL,
  `nombre_seccion` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_seccion`) USING BTREE,
  INDEX `fk_establecimiento`(`fk_establecimiento`) USING BTREE,
  CONSTRAINT `fk_secciones_establecimiento` FOREIGN KEY (`fk_establecimiento`) REFERENCES `establecimiento_nodos` (`id_establecimiento`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of secciones_estacionamiento
-- ----------------------------

-- ----------------------------
-- Table structure for solicitudes_recuperacion
-- ----------------------------
DROP TABLE IF EXISTS `solicitudes_recuperacion`;
CREATE TABLE `solicitudes_recuperacion`  (
  `id_solicitud` int(11) NOT NULL,
  `fk_boleto` int(11) NOT NULL,
  `fk_acomodador` int(11) NULL DEFAULT NULL,
  `hora_solicitud_cliente` datetime NOT NULL,
  `tiempo_estimado_minutos` int(11) NOT NULL,
  `estatus_solicitud` enum('pendiente','en_proceso') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_solicitud`) USING BTREE,
  INDEX `fk_solicitud_boleto`(`fk_boleto`) USING BTREE,
  INDEX `fk_solicitud_acomodador`(`fk_acomodador`) USING BTREE,
  CONSTRAINT `fk_solicitud_acomodador` FOREIGN KEY (`fk_acomodador`) REFERENCES `acomodadores_valet` (`id_acomodador`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_solicitud_boleto` FOREIGN KEY (`fk_boleto`) REFERENCES `boletos_valet` (`id_boleto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of solicitudes_recuperacion
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
