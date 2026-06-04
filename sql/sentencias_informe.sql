-- 1. Muestra el listado de jugadores ordenados de mayor a menor según el número total de goles anotados en todos los partidos.
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    j.posicion,
    SUM(a.gol) AS total_goles
FROM `jugador` j
INNER JOIN `acta` a ON j.id_jugador = a.id_jugador
GROUP BY j.id_jugador, j.nombre, j.apellidos, j.posicion
HAVING total_goles > 0
ORDER BY total_goles DESC;

-- 2. Muestra el número total de partidos que ha jugado cada equipo como local o como visitante en lo que va de temporada.
SELECT 
    e.id_equipo,
    e.nombre AS nombre_equipo,
    e.categoria,
    COUNT(p.id_partido) AS partidos_jugados
FROM `equipo` e
INNER JOIN `partido` p ON e.id_equipo = p.id_equipo_local OR e.id_equipo = p.id_equipo_visitante
GROUP BY e.id_equipo, e.nombre, e.categoria
ORDER BY partidos_jugados DESC, e.nombre ASC;

-- 3. Muestra una lista de los jugadores que han recibido tarjetas (Amarillas o Rojas), 
-- contabilizando cuántas incidencias disciplinarias tienen registradas.
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    COUNT(a.tarjeta) AS total_tarjetas
FROM `jugador` j
INNER JOIN `acta` a ON j.id_jugador = a.id_jugador
WHERE a.tarjeta IS NOT NULL
GROUP BY j.id_jugador, j.nombre, j.apellidos
ORDER BY total_tarjetas DESC;

-- 4. Este informe une a los jugadores con sus familiares directos registrados, mostrando el DNI, teléfono (si aplica) y parentesco.
SELECT 
    j.nombre AS nombre_jugador,
    j.apellidos AS apellidos_jugador,
    j.posicion,
    f.parentesco,
    f.nombre AS nombre_familiar,
    f.apellido1 AS primer_apellido_familiar,
    f.apellido2 AS segundo_apellido_familiar,
    f.dni AS dni_familiar
FROM `jugador` j
INNER JOIN `familiar_jugador` fj ON j.id_jugador = fj.id_jugador
INNER JOIN `familiar` f ON fj.id_familiar = f.id_familiar
ORDER BY j.apellidos ASC, j.nombre ASC;

-- 5. Muestra la efectividad ofensiva de los equipos cuando juegan en su propio estadio, 
-- sumando los goles locales anotados y ordenándolos de mayor a menor.
SELECT 
    e.id_equipo,
    e.nombre AS equipo_local,
    SUM(p.goles_local) AS total_goles_en_casa
FROM `equipo` e
INNER JOIN `partido` p ON e.id_equipo = p.id_equipo_local
GROUP BY e.id_equipo, e.nombre
ORDER BY total_goles_en_casa DESC;
