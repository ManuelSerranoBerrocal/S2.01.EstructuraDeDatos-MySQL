/*

Nivel 2
Ejercicio 1 - YouTube
Intentaremos hacer un modelo sencillo de cómo sería la base de datos para una versión reducida de YouTube.
De cada usuario/a guardamos un identificador único y los siguientes datos:
•	Email
•	Contraseña
•	Nombre de usuario/a
•	Fecha de nacimiento
•	Sexo
•	País
•	Código postal
Un/a usuario/a publica vídeos.
De cada vídeo guardamos un identificador único y los siguientes datos:
•	Título
•	Descripción
•	Tamaño
•	Nombre del archivo de vídeo
•	Duración del vídeo
•	Thumbnail
•	Número de reproducciones
•	Número de likes
•	Número de dislikes
Un vídeo puede tener tres estados diferentes: público, oculto y privado.
Un vídeo puede tener muchas etiquetas.
Una etiqueta se identifica por un identificador único y un nombre de etiqueta.
Interesa guardar quién es el/la usuario/a que publica el vídeo y en qué fecha/hora lo hace.
Un/a usuario/a puede crear un canal.
Un canal tiene un identificador único y los siguientes datos:
•	Nombre
•	Descripción
•	Fecha de creación
Un/a usuario/a puede suscribirse a los canales de otros/as usuarios/as.
Un/a usuario/a puede darle like o dislike a un vídeo una única vez.
Será necesario llevar un registro de los/as usuarios/as que han dado like o dislike a un determinado vídeo y en qué fecha/hora lo hicieron.
Un/a usuario/a puede crear playlists con los vídeos que le gustan.
Cada playlist tiene un identificador único y los siguientes datos:
•	Nombre
•	Fecha de creación
•	Estado (pública o privada)
Un/a usuario/a puede escribir comentarios en un vídeo determinado.
Cada comentario se identifica por un identificador único y contiene:
•	El texto del comentario
•	La fecha/hora en la que se realizó
Un/a usuario/a puede marcar un comentario como me gusta o no me gusta.
Será necesario llevar un registro de los/as usuarios/as que han marcado un comentario como me gusta/no me gusta y la fecha/hora en la que lo hicieron.

*/
CREATE DATABASE youtube;

USE youtube;

-- TABLAS MAESTRAS

CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nombre_usuario VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    sexo VARCHAR(20),
    pais VARCHAR(100),
    codigo_postal VARCHAR(20)
);

CREATE TABLE estado_video (
    id_estado INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estado VARCHAR(50) -- publico, oculto, privado
);

CREATE TABLE estado_playlist (
    id_estado_playlist INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estado VARCHAR(50) -- publica, privada
);

CREATE TABLE etiqueta (
    id_etiqueta INT AUTO_INCREMENT PRIMARY KEY,
    nombre_etiqueta VARCHAR(100) NOT NULL
);

CREATE TABLE tipo_reaccion (
    id_tipo_reaccion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_reaccion VARCHAR(50) -- like / dislike
);

-- TABLAS PRINCIPALES


CREATE TABLE canal (
    id_canal INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    nombre_canal VARCHAR(200) NOT NULL,
    descripcion TEXT,
    fecha_creacion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario)
);

CREATE TABLE video (
    id_video INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    estado_id INT,
    titulo VARCHAR(255),
    descripcion TEXT,
    tamano_mb DECIMAL(10,2),
    nombre_archivo VARCHAR(255),
    duracion_segundos INT,
    thumbnail VARCHAR(255),
    reproducciones INT DEFAULT 0,
    total_likes INT DEFAULT 0,
    total_dislikes INT DEFAULT 0,
    fecha_publicacion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (estado_id) REFERENCES estado_video(id_estado)
);

CREATE TABLE playlist (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    estado_playlist_id INT,
    nombre_playlist VARCHAR(200),
    fecha_creacion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (estado_playlist_id) REFERENCES estado_playlist(id_estado_playlist)
);

CREATE TABLE comentario (
    id_comentario INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    video_id INT NOT NULL,
    texto TEXT,
    fecha_comentario DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (video_id) REFERENCES video(id_video)
);

--  TABLAS TRANSACCIONALES


CREATE TABLE suscripcion_canal (
    id_suscripcion INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    canal_id INT,
    fecha_suscripcion DATETIME,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (canal_id) REFERENCES canal(id_canal)
);

CREATE TABLE reaccion_video (
    id_reaccion_video INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    video_id INT,
    tipo_reaccion_id INT,
    fecha_reaccion DATETIME,
    UNIQUE(usuario_id, video_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (video_id) REFERENCES video(id_video),
    FOREIGN KEY (tipo_reaccion_id) REFERENCES tipo_reaccion(id_tipo_reaccion)
);

CREATE TABLE reaccion_comentario (
    id_reaccion_comentario INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    comentario_id INT,
    tipo_reaccion_id INT,
    fecha_reaccion DATETIME,
    UNIQUE(usuario_id, comentario_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id_usuario),
    FOREIGN KEY (comentario_id) REFERENCES comentario(id_comentario),
    FOREIGN KEY (tipo_reaccion_id) REFERENCES tipo_reaccion(id_tipo_reaccion)
);

--  TABLAS N : N

CREATE TABLE video_etiqueta (
    id_video_etiqueta INT AUTO_INCREMENT PRIMARY KEY,
    video_id INT,
    etiqueta_id INT,
    FOREIGN KEY (video_id) REFERENCES video(id_video),
    FOREIGN KEY (etiqueta_id) REFERENCES etiqueta(id_etiqueta)
);

CREATE TABLE playlist_video (
    id_playlist_video INT AUTO_INCREMENT PRIMARY KEY,
    playlist_id INT,
    video_id INT,
    FOREIGN KEY (playlist_id) REFERENCES playlist(id_playlist),
    FOREIGN KEY (video_id) REFERENCES video(id_video)
);