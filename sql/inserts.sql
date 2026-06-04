USE `club_futbol_db`;

-- Desactivar temporalmente los chequeos para evitar conflictos durante la inserción masiva
SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================
-- 1. TABLA: club (20 filas)
-- =====================================================
INSERT INTO `club` (`id_club`, `nombre`, `ciudad`, `fecha_fundacion`) VALUES
(1, 'Real Club Victoria', 'Madrid', '1920-03-15'),
(2, 'Atlético Metropolitano', 'Madrid', '1947-04-26'),
(3, 'FC Ciudad Condal', 'Barcelona', '1899-11-29'),
(4, 'Unión Deportiva Turia', 'Valencia', '1919-03-18'),
(5, 'Sevilla Imperial CF', 'Sevilla', '1905-10-14'),
(6, 'Real Betis Olimpo', 'Sevilla', '1907-09-12'),
(7, 'Athletic Club de las Canteras', 'Bilbao', '1898-01-01'),
(8, 'Real Sociedad del Norte', 'San Sebastián', '1909-09-07'),
(9, 'Deportivo Hércules', 'Alicante', '1922-10-22'),
(10, 'Málaga Costa de la Luz', 'Málaga', '1948-05-25'),
(11, 'Real Club Celta Atlántico', 'Vigo', '1923-08-23'),
(12, 'Deportivo Brigantium', 'A Coruña', '1906-03-02'),
(13, 'Real Zaragoza Continental', 'Zaragoza', '1932-03-18'),
(14, 'Real Mallorca Marítimo', 'Palma', '1916-03-05'),
(15, 'Osasuna Foral', 'Pamplona', '1920-10-24'),
(16, 'Unión Deportiva Las Palmas Insular', 'Las Palmas', '1949-08-22'),
(17, 'Tenerife Archipiélago', 'Santa Cruz', '1922-11-21'),
(18, 'Real Valladolid Pucela', 'Valladolid', '1928-06-20'),
(19, 'Rayo Vallecano Obrero', 'Madrid', '1924-05-29'),
(20, 'Getafe Azulón', 'Getafe', '1983-02-24');

-- =====================================================
-- 2. TABLA: directivo (20 filas)
-- =====================================================
INSERT INTO `directivo` (`id_directivo`, `nombre`, `apellidos`, `telefono`, `cargo`, `id_club`) VALUES
(1, 'Florentino', 'Pérez Gómez', '601111111', 'Presidente', 1),
(2, 'José María', 'Álvarez del Manzano', '602222222', 'Vicepresidente', 1),
(3, 'Enrique', 'Cerezo Torres', '603333333', 'Presidente', 2),
(4, 'Joan', 'Laporta Estruch', '604444444', 'Presidente', 3),
(5, 'Rafa', 'Yuste Abel', '605555555', 'Vicepresidente Deportivo', 3),
(6, 'Layhoon', 'Chan', '606666666', 'Presidenta Ejecutiva', 4),
(7, 'José', 'Castro Carmona', '607777777', 'Presidente', 5),
(8, 'Monchi', 'Rodríguez Verdejo', '608888888', 'Director General', 5),
(9, 'Ángel', 'Haro García', '609999999', 'Presidente', 6),
(10, 'Jon', 'Uriarte Uranga', '610101010', 'Presidente', 7),
(11, 'Jokin', 'Aperribay Bedialauneta', '611111111', 'Presidente', 8),
(12, 'Roberto', 'Carlos Ortiz', '612121212', 'Director Institucional', 9),
(13, 'Carlos', 'Mouriño Atanes', '613131313', 'Presidente de Honor', 11),
(14, 'Marián', 'Mouriño Terrazo', '614141414', 'Presidenta', 11),
(15, 'Antonio', 'Couceiro Méndez', '615151515', 'Presidente', 12),
(16, 'Jorge', 'Mas Santos', '616161616', 'Presidente Ejecutivo', 13),
(17, 'Andy', 'Kohlberg', '617171717', 'Presidente', 14),
(18, 'Luis', 'Sabaté Alfonso', '618181818', 'Director de Negocio', 15),
(19, 'Raúl', 'Martín Presa', '619191919', 'Presidente', 19),
(20, 'Ángel', 'Torres Sánchez', '620202020', 'Presidente', 20);

-- =====================================================
-- 3. TABLA: equipo (20 filas)
-- =====================================================
INSERT INTO `equipo` (`id_equipo`, `nombre`, `categoria`, `id_club`) VALUES
(1, 'Real Club Victoria A', 'Primera División', 1),
(2, 'Real Club Victoria B', 'Segunda División', 1),
(3, 'Atlético Metropolitano A', 'Primera División', 2),
(4, 'Atlético Metropolitano B', 'Primera RFEF', 2),
(5, 'FC Ciudad Condal A', 'Primera División', 3),
(6, 'FC Ciudad Condal B', 'Primera RFEF', 3),
(7, 'Unión Deportiva Turia A', 'Primera División', 4),
(8, 'Sevilla Imperial CF A', 'Primera División', 5),
(9, 'Real Betis Olimpo A', 'Primera División', 6),
(10, 'Athletic Club Canteras A', 'Primera División', 7),
(11, 'Real Sociedad Norte A', 'Primera División', 8),
(12, 'Deportivo Hércules A', 'Segunda RFEF', 9),
(13, 'Málaga Costa Luz A', 'Primera RFEF', 10),
(14, 'Celta Atlántico A', 'Primera División', 11),
(15, 'Deportivo Brigantium A', 'Primera RFEF', 12),
(16, 'Real Zaragoza A', 'Segunda División', 13),
(17, 'Real Mallorca A', 'Primera División', 14),
(18, 'Osasuna Foral A', 'Primera División', 15),
(19, 'Rayo Vallecano Obrero A', 'Primera División', 19),
(20, 'Getafe Azulón A', 'Primera División', 20);

-- =====================================================
-- 4. TABLA: jugador (20 filas)
-- =====================================================
INSERT INTO `jugador` (`id_jugador`, `nombre`, `apellidos`, `fecha_nacimiento`, `dorsal`, `posicion`) VALUES
(1, 'Iker', 'Casillas Fernández', '1981-05-20', 1, 'Portero'),
(2, 'Sergio', 'Ramos García', '1986-03-30', 4, 'Defensa'),
(3, 'Gerard', 'Piqué Bernabéu', '1987-02-02', 3, 'Defensa'),
(4, 'Andrés', 'Iniesta Luján', '1984-05-11', 8, 'Centrocampista'),
(5, 'Xavi', 'Hernández Creus', '1980-01-25', 6, 'Centrocampista'),
(6, 'David', 'Villa Sánchez', '1981-12-03', 7, 'Delantero'),
(7, 'Fernando', 'Torres Sanz', '1984-03-20', 9, 'Delantero'),
(8, 'Koke', 'Resurrección Merodio', '1992-01-08', 6, 'Centrocampista'),
(9, 'Jesús', 'Navas González', '1985-11-21', 16, 'Defensa'),
(10, 'Iago', 'Aspas Juncal', '1987-08-01', 10, 'Delantero'),
(11, 'Unai', 'Simón Mendibil', '1997-06-11', 1, 'Portero'),
(12, 'Mikel', 'Oyarzabal Ugarte', '1997-04-21', 21, 'Delantero'),
(13, 'Pedri', 'González López', '2002-11-25', 8, 'Centrocampista'),
(14, 'Gavi', 'Páez Gavira', '2004-08-05', 6, 'Centrocampista'),
(15, 'Álvaro', 'Morata Martín', '1992-10-23', 19, 'Delantero'),
(16, 'Dani', 'Carvajal Ramos', '1992-01-11', 2, 'Defensa'),
(17, 'Marcos', 'Llorente Moreno', '1995-01-30', 14, 'Centrocampista'),
(18, 'Nico', 'Williams Arthuer', '2002-07-12', 11, 'Delantero'),
(19, 'Dani', 'Olmo Carvajal', '1998-05-07', 10, 'Centrocampista'),
(20, 'Pau', 'Torres Rosario', '1997-01-16', 4, 'Defensa');

-- =====================================================
-- 5. TABLA: entrenador (20 filas)
-- =====================================================
INSERT INTO `entrenador` (`id_entrenador`, `nombre`, `apellidos`, `telefono`) VALUES
(1, 'Vicente', 'del Bosque González', '621111111'),
(2, 'Luis', 'Aragonés Suárez', '622222222'),
(3, 'Pep', 'Guardiola Sala', '623333333'),
(4, 'Diego', 'Simeone González', '624444444'),
(5, 'Carlo', 'Ancelotti', '625555555'),
(6, 'Luis', 'Enrique Martínez', '626666666'),
(7, 'Ernesto', 'Valverde Tejedor', '627777777'),
(8, 'Imanol', 'Alguacil Barrenetxea', '628628628'),
(9, 'Manuel', 'Pellegrini Ripamonti', '629629629'),
(10, 'José', 'Luis Mendilibar', '630303030'),
(11, 'Marcelino', 'García Toral', '631313131'),
(12, 'Xavi', 'García Pimienta', '632323232'),
(13, 'Rubén', 'Baraja Vegas', '633333333'),
(14, 'Michel', 'Sánchez Muñoz', '634343434'),
(15, 'Jagoba', 'Arrasate Elustondo', '635353535'),
(16, 'Quique', 'Sánchez Flores', '636363636'),
(17, 'Paco', 'Jémez Martín', '637373737'),
(18, 'Pepe', 'Mel Pérez', '638383838'),
(19, 'Javi', 'Calleja Revilla', '639393939'),
(20, 'Claudio', 'Giráldez González', '640404040');

-- =====================================================
-- 6. TABLA: entrenador_equipo (20 filas)
-- =====================================================
INSERT INTO `entrenador_equipo` (`id_entrenador`, `id_equipo`) VALUES
(1, 1), (2, 2), (3, 5), (4, 3), (5, 1), 
(6, 6), (7, 10), (8, 11), (9, 9), (10, 8), 
(11, 4), (12, 13), (13, 7), (14, 12), (15, 18), 
(16, 20), (17, 19), (18, 16), (19, 15), (20, 14);

-- =====================================================
-- 7. TABLA: partido (20 filas)
-- =====================================================
INSERT INTO `partido` (`id_partido`, `fecha`, `hora`, `goles_local`, `goles_visitante`, `id_equipo_local`, `id_equipo_visitante`) VALUES
(1, '2026-01-10', '21:00:00', 2, 1, 1, 3),
(2, '2026-01-11', '18:30:00', 0, 0, 5, 7),
(3, '2026-01-17', '16:15:00', 3, 2, 8, 9),
(4, '2026-01-18', '21:00:00', 1, 1, 10, 11),
(5, '2026-01-24', '14:00:00', 0, 2, 14, 1),
(6, '2026-01-25', '18:30:00', 4, 1, 3, 5),
(7, '2026-01-31', '21:00:00', 2, 2, 7, 8),
(8, '2026-02-01', '16:15:00', 1, 0, 9, 10),
(9, '2026-02-07', '18:30:00', 0, 3, 11, 3),
(10, '2026-02-08', '21:00:00', 2, 1, 17, 18),
(11, '2026-02-14', '16:15:00', 1, 1, 19, 20),
(12, '2026-02-15', '18:30:00', 0, 2, 2, 4),
(13, '2026-02-21', '21:00:00', 3, 0, 5, 1),
(14, '2026-02-22', '14:00:00', 1, 2, 13, 15),
(15, '2026-02-28', '16:15:00', 2, 1, 16, 12),
(16, '2026-03-01', '18:30:00', 0, 0, 6, 4),
(17, '2026-03-07', '21:00:00', 1, 2, 3, 17),
(18, '2026-03-08', '16:15:00', 4, 2, 18, 19),
(19, '2026-03-14', '18:30:00', 1, 0, 20, 14),
(20, '2026-03-15', '21:00:00', 2, 3, 7, 5);

-- =====================================================
-- 8. TABLA: alineacion (20 filas)
-- Relaciona un equipo, un jugador y un partido específico
-- =====================================================
INSERT INTO `alineacion` (`id_equipo`, `id_jugador`, `id_partido`) VALUES
(1, 1, 1), (1, 2, 1), (3, 7, 1), (3, 8, 1), -- Partido 1 (Real Victoria vs At. Metropolitano)
(5, 3, 2), (5, 4, 2), (5, 5, 2), (7, 13, 2), -- Partido 2
(8, 6, 3), (8, 9, 3), (9, 14, 3), (9, 15, 3), -- Partido 3
(10, 11, 4), (10, 18, 4), (11, 12, 4),        -- Partido 4
(14, 10, 5), (1, 1, 5),   (1, 16, 5),         -- Partido 5
(3, 7, 6),   (5, 5, 6);                       -- Partido 6

-- =====================================================
-- 9. TABLA: acta (20 filas)
-- Registra estadísticas de un jugador en un partido
-- =====================================================
INSERT INTO `acta` (`id_jugador`, `id_partido`, `gol`, `tarjeta`, `sustitucion`, `incidencias`) VALUES
(1, 1, 0, NULL, NULL, 'Portería sin incidentes graves.'),
(2, 1, 1, 'Amarilla', NULL, 'Gol de cabeza tras tiro de esquina.'),
(7, 1, 1, NULL, 'Minuto 75 por Dorsal 15', 'Molestias musculares leves.'),
(8, 1, 0, 'Roja', NULL, 'Doble amonestación por falta táctica.'),
(3, 2, 0, NULL, NULL, 'Partido limpio.'),
(4, 2, 0, 'Amarilla', 'Minuto 80 por Dorsal 14', 'Protestar una decisión arbitral.'),
(5, 2, 0, NULL, NULL, 'Capitaneó al equipo todo el juego.'),
(6, 3, 2, NULL, NULL, 'Jugador del partido.'),
(9, 3, 1, NULL, NULL, 'Asistencia y gol por la banda derecha.'),
(14, 3, 0, 'Amarilla', NULL, 'Falta reiterada en medio campo.'),
(15, 3, 2, NULL, NULL, 'Marcó los dos goles de su escuadra.'),
(11, 4, 0, NULL, NULL, 'Destacada actuación bajo palos.'),
(18, 4, 1, NULL, NULL, 'Velocidad desbordante por banda.'),
(12, 4, 1, NULL, NULL, 'Penalti ejecutado con éxito.'),
(10, 5, 0, NULL, 'Minuto 60', 'Cambio táctico.'),
(16, 5, 0, 'Amarilla', NULL, 'Frenó un contraataque peligroso.'),
(13, 2, 0, NULL, NULL, 'Buen despliegue físico.'),
(5, 6, 1, NULL, NULL, 'Gol de tiro libre directo.'),
(7, 6, 2, NULL, NULL, 'Doblete en la segunda mitad.'),
(3, 6, 0, 'Amarilla', NULL, 'Mano deliberada en el área.');

-- =====================================================
-- 10. TABLA: familiar (20 filas)
-- =====================================================
INSERT INTO `familiar` (`id_familiar`, `dni`, `nombre`, `apellido1`, `apellido2`, `parentesco`) VALUES
(1, '12345678A', 'María Del Carmen', 'Fernández', 'González', 'Madre'),
(2, '23456789B', 'José Manuel', 'Casillas', 'Fernández', 'Padre'),
(3, '34567890C', 'Pilar', 'García', 'Ramos', 'Madre'),
(4, '45678901D', 'Joan', 'Piqué', 'Rovira', 'Padre'),
(5, '56789012E', 'Montserrat', 'Bernabéu', 'Guitart', 'Madre'),
(6, '67890123F', 'José Antonio', 'Iniesta', 'Luján', 'Padre'),
(7, '78901234G', 'Joaquín', 'Hernández', 'Creus', 'Padre'),
(8, '89012345H', 'Ana María', 'Sánchez', 'Villa', 'Madre'),
(9, '90123456I', 'José', 'Torres', 'Sanz', 'Padre'),
(10, '01234567J', 'Beatriz', 'Resurrección', 'Merodio', 'Madre'),
(11, '11223344K', 'Mariano', 'Navas', 'Jesús', 'Padre'),
(12, '22334455L', 'María', 'Juncal', 'Aspas', 'Madre'),
(13, '33445566M', 'Marcos', 'Simón', 'Mendibil', 'Padre'),
(14, '44556677N', 'Ainhoa', 'Ugarte', 'Oyarzabal', 'Madre'),
(15, '55667788O', 'Fernando', 'González', 'López', 'Padre'),
(16, '66778899P', 'Pablo', 'Páez', 'Gavira', 'Padre'),
(17, '77889900Q', 'Alfonso', 'Morata', 'Martín', 'Padre'),
(18, '88990011R', 'Mariano', 'Carvajal', 'Ramos', 'Padre'),
(19, '99001122S', 'María', 'Williams', 'Arthuer', 'Madre'),
(20, '10203040T', 'Marta', 'Olmo', 'Carvajal', 'Madre');

-- =====================================================
-- 11. TABLA: familiar_jugador (20 filas)
-- =====================================================
INSERT INTO `familiar_jugador` (`id_familiar`, `id_jugador`) VALUES
(1, 1),  (2, 1),  -- Padres de Iker Casillas
(3, 2),           -- Madre de Sergio Ramos
(4, 3),  (5, 3),  -- Padres de Gerard Piqué
(6, 4),           -- Padre de Andrés Iniesta
(7, 5),           -- Padre de Xavi Hernández
(8, 6),           -- Madre de David Villa
(9, 7),           -- Padre de Fernando Torres
(10, 8),          -- Madre de Koke Resurrección
(11, 9),          -- Padre de Jesús Navas
(12, 10),         -- Madre de Iago Aspas
(13, 11),         -- Padre de Unai Simón
(14, 12),         -- Madre de Mikel Oyarzabal
(15, 13),         -- Padre de Pedri
(16, 14),         -- Padre de Gavi
(17, 15),         -- Padre de Álvaro Morata
(18, 16),         -- Padre de Dani Carvajal
(19, 18),         -- Madre de Nico Williams
(20, 19);         -- Madre de Dani Olmo

-- Volver a activar los chequeos de claves foráneas
SET FOREIGN_KEY_CHECKS = 1;