/*
Nivel 3
- Ejercicio 1 - Spotify
Trataremos de hacer un modelo sencillo de cómo sería la base de datos necesaria para Spotify.

Existen dos tipos de usuarios: free y premium. De cada usuario/a guardamos un identificador único: Email, password, nombre de usuario/a, fecha de nacimiento, sexo, país, código postal.

Los usuarios/as premium hacen suscripciones. Los datos necesarios a guardar para cada suscripción son: Fecha de inicio de la suscripción, fecha de renovación del servicio, una forma de pago, que puede ser mediante tarjeta de crédito o PayPal.

De las tarjetas de crédito guardamos el número de tarjeta, mes y año de caducidad y el código de seguridad. De los usuarios/as que pagan con PayPal guardamos el nombre de usuario/a de PayPal. Nos interesa llevar un registro de todos los pagos que un usuario/a premium ha ido realizando durante el período que está suscrito. De cada pago se guarda: La fecha, un número de orden (que es único), un total.

Un usuario puede crear muchas playlists. De cada playlist guardamos: Un título, el número de canciones que contiene, un identificador único, una fecha de creación.

Cuando un usuario borra una playlist no se borra del sistema, sino que se marca como que ha sido eliminada. De esta forma el usuario puede volver a recuperar sus playlists en caso de que las haya eliminado por error. Es necesario almacenar la fecha en la que la playlist ha sido marcada como eliminada.

Podemos decir que existen dos tipos de playlists: activas y borradas. Una playlist que está activa puede ser compartida con otros usuarios/as, esto significa que otros usuarios/as pueden añadir canciones a ella. En una lista compartida nos interesa saber qué usuario ha sido el que ha añadido cada canción y en qué fecha lo hizo.
Una canción sólo puede pertenecer a un único álbum. Un álbum puede contener muchas canciones. Un álbum ha sido publicado por un/a único/a artista. Un/a artista puede haber publicado muchos álbumes. De cada canción guardamos un identificador único: Un título, una duración, el número de veces que ha sido reproducida por los usuarios de Spotify.

De cada álbum guardamos un identificador único: Título, año de publicación, una imagen con portada.
De cada artista guardamos un identificador único: Nombre, una imagen del artista

Un usuario/a puede seguir a muchos/as artistas. Un/a artista puede estar relacionado/a con otros artistas que hagan música similar. De modo que Spotify pueda mostrarnos un listado de artistas relacionados con los artistas que nos gustan. También nos interesa guardar cuáles son los álbumes y canciones favoritas de un usuario/a. Un usuario puede seleccionar muchos álbumes y muchas canciones como favoritas.

NOTA: Una vez creadas las bases de datos, llenaremos las tablas con datos de prueba para verificar que las relaciones son correctas.
*/


CREATE DATABASE spotify;

USE spotify;

-- TABLAS MAESTRAS

CREATE TABLE tipo_usuario (
    id_tipo_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(50) -- free / premium
);

CREATE TABLE forma_pago (
    id_forma_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre_forma_pago VARCHAR(50) -- tarjeta / paypal
);

CREATE TABLE estado_playlist (
    id_estado_playlist INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estado VARCHAR(50) -- activa / eliminada
);

-- TABLAS PRINCIPALES

CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    tipo_usuario_id INT,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255),
    nombre_usuario VARCHAR(100),
    fecha_nacimiento DATE,
    sexo VARCHAR(20),
    pais VARCHAR(100),
    codigo_postal VARCHAR(20),
    FOREIGN KEY (tipo_usuario_id) REFERENCES tipo_usuario(id_tipo_usuario)
);

CREATE TABLE suscripcion (
    id_suscripcion INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    forma_pago_id INT,
    fecha_inicio DATE,
    fecha_renovacion DATE,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (forma_pago_id) REFERENCES forma_pago(id_forma_pago)
);

CREATE TABLE tarjeta (
    id_tarjeta INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    numero_tarjeta VARCHAR(30),
    mes_caducidad INT,
    anio_caducidad INT,
    cvv VARCHAR(10),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario)
);

CREATE TABLE paypal (
    id_paypal INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    usuario_paypal VARCHAR(150),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario)
);

CREATE TABLE pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    numero_orden VARCHAR(100) UNIQUE,
    fecha_pago DATETIME,
    total DECIMAL(10,2),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario)
);

-- MUSICA

CREATE TABLE artista (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nombre_artista VARCHAR(200),
    imagen_artista VARCHAR(255)
);

CREATE TABLE album (
    id_album INT AUTO_INCREMENT PRIMARY KEY,
    artista_id INT,
    titulo_album VARCHAR(200),
    anio_publicacion INT,
    imagen_portada VARCHAR(255),
    FOREIGN KEY (artista_id) REFERENCES artista(id_artista)
);

CREATE TABLE cancion (
    id_cancion INT AUTO_INCREMENT PRIMARY KEY,
    album_id INT,
    titulo_cancion VARCHAR(200),
    duracion_segundos INT,
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (album_id) REFERENCES album(id_album)
);

-- PLAYLISTS

CREATE TABLE playlist (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    estado_playlist_id INT,
    titulo_playlist VARCHAR(200),
    fecha_creacion DATETIME,
    fecha_eliminacion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (estado_playlist_id) REFERENCES estado_playlist(id_estado_playlist)
);

-- RELACIONES N : N

CREATE TABLE playlist_cancion (
    id_playlist_cancion INT AUTO_INCREMENT PRIMARY KEY,
    playlist_id INT,
    cancion_id INT,
    usuario_agrega_id INT,
    fecha_agregado DATETIME,
    FOREIGN KEY (playlist_id) REFERENCES playlist(id_playlist),
    FOREIGN KEY (cancion_id) REFERENCES cancion(id_cancion),
    FOREIGN KEY (usuario_agrega_id) REFERENCES usuario(id_usuario)
);

CREATE TABLE usuario_artista (
    id_usuario_artista INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    artista_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (artista_id) REFERENCES artista(id_artista)
);

CREATE TABLE artista_relacionado (
    id_artista_rel INT AUTO_INCREMENT PRIMARY KEY,
    artista_id INT,
    artista_relacionado_id INT,
    FOREIGN KEY (artista_id) REFERENCES artista(id_artista),
    FOREIGN KEY (artista_relacionado_id) REFERENCES artista(id_artista)
);

CREATE TABLE usuario_cancion_favorita (
    id_usuario_cancion INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    cancion_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (cancion_id) REFERENCES cancion(id_cancion)
);

CREATE TABLE usuario_album_favorito (
    id_usuario_album INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    album_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (album_id) REFERENCES album(id_album)
);