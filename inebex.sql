-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 31-10-2025 a las 18:17:40
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `inebex`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `actividades_log`
--

CREATE TABLE `actividades_log` (
  `id_log` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `accion` varchar(100) NOT NULL,
  `detalle` text DEFAULT NULL,
  `estado_registro` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  `id_cita` int(11) DEFAULT NULL,
  `id_expediente` int(11) DEFAULT NULL,
  `fecha_hora` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo_documentos`
--

CREATE TABLE `archivo_documentos` (
  `id_archivo` int(11) NOT NULL,
  `id_expediente` int(11) NOT NULL,
  `id_tipo_doc` int(11) NOT NULL,
  `nombre_original` varchar(255) NOT NULL,
  `ruta` varchar(255) NOT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `tamano_bytes` bigint(20) DEFAULT NULL,
  `fecha_subida` datetime NOT NULL,
  `id_usuario_subio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `id_cita` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_tipo_cita` int(11) NOT NULL,
  `inicio` datetime NOT NULL,
  `fin` datetime NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `observaciones` text DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cita_asignacion`
--

CREATE TABLE `cita_asignacion` (
  `id_asignacion` int(11) NOT NULL,
  `id_cita` int(11) NOT NULL,
  `id_usuario_responsable` int(11) NOT NULL,
  `asignado_en` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `expedientes`
--

CREATE TABLE `expedientes` (
  `id_expediente` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_perfil` int(11) NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `estado` enum('creado','revision','aprobado','rechazado','eliminado') NOT NULL DEFAULT 'creado',
  `observaciones` text DEFAULT NULL,
  `fecha_revision` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `expediente_documentos`
--

CREATE TABLE `expediente_documentos` (
  `id_exp_doc` int(11) NOT NULL,
  `id_expediente` int(11) NOT NULL,
  `id_tipo_doc` int(11) NOT NULL,
  `presentado` tinyint(1) NOT NULL DEFAULT 0,
  `vigente` tinyint(1) NOT NULL DEFAULT 0,
  `buen_estado` tinyint(1) NOT NULL DEFAULT 0,
  `observaciones` text DEFAULT NULL,
  `fecha_verificacion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencias`
--

CREATE TABLE `incidencias` (
  `id_incidencia` int(11) NOT NULL,
  `id_usuario_reporta` int(11) NOT NULL,
  `id_cita` int(11) DEFAULT NULL,
  `id_expediente` int(11) DEFAULT NULL,
  `id_usuario_responsable` int(11) DEFAULT NULL,
  `tipo` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `observaciones_gestion` text DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL,
  `fecha_actualizacion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfil_documentacion`
--

CREATE TABLE `perfil_documentacion` (
  `id_perfil` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfil_requisitos`
--

CREATE TABLE `perfil_requisitos` (
  `id_perfil` int(11) NOT NULL,
  `id_tipo_doc` int(11) NOT NULL,
  `requiere_vigencia` tinyint(1) NOT NULL DEFAULT 0,
  `otros_requisitos` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte_generado`
--

CREATE TABLE `reporte_generado` (
  `id_reporte` int(11) NOT NULL,
  `id_plantilla` int(11) DEFAULT NULL,
  `filtros_json` text DEFAULT NULL,
  `formato` enum('pantalla','xlsx','pdf') DEFAULT 'pantalla',
  `generado_por` int(11) NOT NULL,
  `generado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte_plantilla`
--

CREATE TABLE `reporte_plantilla` (
  `id_plantilla` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `filtros_json` text NOT NULL,
  `creado_por` int(11) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `nombre_rol` varchar(50) DEFAULT NULL,
  `descripcion` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre_rol`, `descripcion`) VALUES
(1, 'admin', 'Administrador del sistema'),
(2, 'secre', 'Secretaria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos_cita`
--

CREATE TABLE `tipos_cita` (
  `id_tipo_cita` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `duracion_minutos` int(4) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_documento`
--

CREATE TABLE `tipo_documento` (
  `id_tipo_doc` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `requiere_buen_estado` tinyint(1) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `creado_en` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `correo` varchar(50) DEFAULT NULL,
  `contraseña` varchar(50) DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `id_rol` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `correo`, `contraseña`, `estado`, `id_rol`) VALUES
(1, 'Nataly', 'admin@inebex.com', 'admin12345', 'activo', 1),
(2, 'Ingrid', 'secre@inebex.com', 'secre123', 'activo', 1),
(10, 'Pablo', 'pablo@inebex.com', '12345@', 'activo', 2),
(11, 'Kevin', 'kevin@inebex.com', '123456', 'activo', 1),
(12, 'Natalia', 'natalia@inebex.com', 'natt23', 'activo', 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `actividades_log`
--
ALTER TABLE `actividades_log`
  ADD PRIMARY KEY (`id_log`),
  ADD KEY `id_cita` (`id_cita`),
  ADD KEY `id_expediente` (`id_expediente`),
  ADD KEY `idx_usuario_fecha` (`id_usuario`,`fecha_hora`);

--
-- Indices de la tabla `archivo_documentos`
--
ALTER TABLE `archivo_documentos`
  ADD PRIMARY KEY (`id_archivo`),
  ADD KEY `archivo_documentos_ibfk_1` (`id_expediente`),
  ADD KEY `archivo_documentos_ibfk_2` (`id_tipo_doc`),
  ADD KEY `archivo_documentos_ibfk_3` (`id_usuario_subio`);

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`id_cita`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_tipo_cita` (`id_tipo_cita`);

--
-- Indices de la tabla `cita_asignacion`
--
ALTER TABLE `cita_asignacion`
  ADD PRIMARY KEY (`id_asignacion`),
  ADD UNIQUE KEY `uk_cita_responsable` (`id_cita`),
  ADD KEY `id_usuario_responsable` (`id_usuario_responsable`);

--
-- Indices de la tabla `expedientes`
--
ALTER TABLE `expedientes`
  ADD PRIMARY KEY (`id_expediente`),
  ADD KEY `expedientes_ibfk_1` (`id_usuario`),
  ADD KEY `expedientes_ibfk_2` (`id_perfil`);

--
-- Indices de la tabla `expediente_documentos`
--
ALTER TABLE `expediente_documentos`
  ADD PRIMARY KEY (`id_exp_doc`),
  ADD KEY `expediente_documentos_ibfk_1` (`id_expediente`),
  ADD KEY `expediente_documentos_ibfk_2` (`id_tipo_doc`);

--
-- Indices de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD PRIMARY KEY (`id_incidencia`),
  ADD KEY `id_usuario_reporta` (`id_usuario_reporta`),
  ADD KEY `id_usuario_responsable` (`id_usuario_responsable`),
  ADD KEY `id_cita` (`id_cita`),
  ADD KEY `id_expediente` (`id_expediente`),
  ADD KEY `idx_estado_incidencia` (`estado`);

--
-- Indices de la tabla `perfil_documentacion`
--
ALTER TABLE `perfil_documentacion`
  ADD PRIMARY KEY (`id_perfil`);

--
-- Indices de la tabla `perfil_requisitos`
--
ALTER TABLE `perfil_requisitos`
  ADD PRIMARY KEY (`id_perfil`,`id_tipo_doc`),
  ADD KEY `perfil_requisitos_ibfk_2` (`id_tipo_doc`);

--
-- Indices de la tabla `reporte_generado`
--
ALTER TABLE `reporte_generado`
  ADD PRIMARY KEY (`id_reporte`),
  ADD KEY `id_plantilla` (`id_plantilla`),
  ADD KEY `generado_por` (`generado_por`);

--
-- Indices de la tabla `reporte_plantilla`
--
ALTER TABLE `reporte_plantilla`
  ADD PRIMARY KEY (`id_plantilla`),
  ADD KEY `creado_por` (`creado_por`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `tipos_cita`
--
ALTER TABLE `tipos_cita`
  ADD PRIMARY KEY (`id_tipo_cita`),
  ADD UNIQUE KEY `uk_nombre_cita` (`nombre`);

--
-- Indices de la tabla `tipo_documento`
--
ALTER TABLE `tipo_documento`
  ADD PRIMARY KEY (`id_tipo_doc`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `actividades_log`
--
ALTER TABLE `actividades_log`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `archivo_documentos`
--
ALTER TABLE `archivo_documentos`
  MODIFY `id_archivo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `id_cita` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cita_asignacion`
--
ALTER TABLE `cita_asignacion`
  MODIFY `id_asignacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `expedientes`
--
ALTER TABLE `expedientes`
  MODIFY `id_expediente` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `expediente_documentos`
--
ALTER TABLE `expediente_documentos`
  MODIFY `id_exp_doc` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  MODIFY `id_incidencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `perfil_documentacion`
--
ALTER TABLE `perfil_documentacion`
  MODIFY `id_perfil` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reporte_generado`
--
ALTER TABLE `reporte_generado`
  MODIFY `id_reporte` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reporte_plantilla`
--
ALTER TABLE `reporte_plantilla`
  MODIFY `id_plantilla` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `tipos_cita`
--
ALTER TABLE `tipos_cita`
  MODIFY `id_tipo_cita` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tipo_documento`
--
ALTER TABLE `tipo_documento`
  MODIFY `id_tipo_doc` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `actividades_log`
--
ALTER TABLE `actividades_log`
  ADD CONSTRAINT `actividades_log_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `actividades_log_ibfk_2` FOREIGN KEY (`id_cita`) REFERENCES `citas` (`id_cita`) ON DELETE SET NULL,
  ADD CONSTRAINT `actividades_log_ibfk_3` FOREIGN KEY (`id_expediente`) REFERENCES `expedientes` (`id_expediente`) ON DELETE SET NULL;

--
-- Filtros para la tabla `archivo_documentos`
--
ALTER TABLE `archivo_documentos`
  ADD CONSTRAINT `archivo_documentos_ibfk_1` FOREIGN KEY (`id_expediente`) REFERENCES `expedientes` (`id_expediente`) ON DELETE CASCADE,
  ADD CONSTRAINT `archivo_documentos_ibfk_2` FOREIGN KEY (`id_tipo_doc`) REFERENCES `tipo_documento` (`id_tipo_doc`),
  ADD CONSTRAINT `archivo_documentos_ibfk_3` FOREIGN KEY (`id_usuario_subio`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`id_tipo_cita`) REFERENCES `tipos_cita` (`id_tipo_cita`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `cita_asignacion`
--
ALTER TABLE `cita_asignacion`
  ADD CONSTRAINT `cita_asignacion_ibfk_1` FOREIGN KEY (`id_cita`) REFERENCES `citas` (`id_cita`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cita_asignacion_ibfk_2` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `expedientes`
--
ALTER TABLE `expedientes`
  ADD CONSTRAINT `expedientes_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `expedientes_ibfk_2` FOREIGN KEY (`id_perfil`) REFERENCES `perfil_documentacion` (`id_perfil`);

--
-- Filtros para la tabla `expediente_documentos`
--
ALTER TABLE `expediente_documentos`
  ADD CONSTRAINT `expediente_documentos_ibfk_1` FOREIGN KEY (`id_expediente`) REFERENCES `expedientes` (`id_expediente`) ON DELETE CASCADE,
  ADD CONSTRAINT `expediente_documentos_ibfk_2` FOREIGN KEY (`id_tipo_doc`) REFERENCES `tipo_documento` (`id_tipo_doc`);

--
-- Filtros para la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD CONSTRAINT `incidencias_ibfk_1` FOREIGN KEY (`id_usuario_reporta`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `incidencias_ibfk_2` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  ADD CONSTRAINT `incidencias_ibfk_3` FOREIGN KEY (`id_cita`) REFERENCES `citas` (`id_cita`) ON DELETE SET NULL,
  ADD CONSTRAINT `incidencias_ibfk_4` FOREIGN KEY (`id_expediente`) REFERENCES `expedientes` (`id_expediente`) ON DELETE SET NULL;

--
-- Filtros para la tabla `perfil_requisitos`
--
ALTER TABLE `perfil_requisitos`
  ADD CONSTRAINT `perfil_requisitos_ibfk_1` FOREIGN KEY (`id_perfil`) REFERENCES `perfil_documentacion` (`id_perfil`),
  ADD CONSTRAINT `perfil_requisitos_ibfk_2` FOREIGN KEY (`id_tipo_doc`) REFERENCES `tipo_documento` (`id_tipo_doc`);

--
-- Filtros para la tabla `reporte_generado`
--
ALTER TABLE `reporte_generado`
  ADD CONSTRAINT `reporte_generado_ibfk_1` FOREIGN KEY (`id_plantilla`) REFERENCES `reporte_plantilla` (`id_plantilla`),
  ADD CONSTRAINT `reporte_generado_ibfk_2` FOREIGN KEY (`generado_por`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `reporte_plantilla`
--
ALTER TABLE `reporte_plantilla`
  ADD CONSTRAINT `reporte_plantilla_ibfk_1` FOREIGN KEY (`creado_por`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
