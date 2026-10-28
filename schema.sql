-- Esquema de blockips.db (SQLite), extraído de la base real el 2026-10-28.
--
-- No hace falta ejecutarlo: database.py crea `access` y `blocked` automáticamente
-- (CREATE TABLE IF NOT EXISTS) la primera vez que se abre una base nueva.
-- Para crearla a mano:  sqlite3 blockips.db < schema.sql
--
-- Tamaño de la base en el momento de retirarla: 338 MB
--   access         1.400.594 filas (accesos de nginx desde 2020)
--   blocked            8.883 filas (IPs bloqueadas)
--   access_unique     10.568 filas

-- Una fila por línea de /var/log/nginx/access.log (la carga parselog.py)
CREATE TABLE IF NOT EXISTS access (
    ipaddress text,
    user text,
    dateandtime datetime,
    method text,
    url text,
    statuscode integer,
    bytessent integer,
    referer text,
    useragent text,
    encoded integer,
    PRIMARY KEY (ipaddress, dateandtime, method, url)
);

-- IPs a bloquear; logic.py genera con ella /etc/nginx/conf.d/blockips.conf
CREATE TABLE IF NOT EXISTS blocked (
    ipaddress text PRIMARY KEY,
    url text,
    date datetime
);

-- No la crea ni la usa el programa: se creó a mano en una sesión interactiva
-- (misma estructura que access, sin clave primaria). Se conserva por documentación.
CREATE TABLE IF NOT EXISTS access_unique (
    ipaddress TEXT,
    user TEXT,
    dateandtime NUM,
    method TEXT,
    url TEXT,
    statuscode INT,
    bytessent INT,
    referer TEXT,
    useragent TEXT,
    encoded INT
);
