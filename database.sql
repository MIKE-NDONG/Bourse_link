CREATE DATABASE IF NOT EXISTS bourselink CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bourselink;

CREATE TABLE users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(80) NOT NULL,
 last_name VARCHAR(80) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE diploma_catalog (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 diploma_name VARCHAR(120) NOT NULL UNIQUE,
 sort_order INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE user_diplomas (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id BIGINT UNSIGNED NOT NULL,
 diploma_name VARCHAR(120) NOT NULL,
 institution VARCHAR(160) NULL,
 year_obtained SMALLINT UNSIGNED NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_user_diplomas_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 INDEX idx_user_diplomas (user_id,diploma_name)
) ENGINE=InnoDB;

CREATE TABLE scholarships (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(180) NOT NULL,
 country VARCHAR(80) NOT NULL,
 level VARCHAR(100) NOT NULL,
 field VARCHAR(120) NOT NULL,
 funding VARCHAR(120) NOT NULL DEFAULT 'Financement variable',
 description TEXT NOT NULL,
 image_url VARCHAR(500) NOT NULL,
 is_featured TINYINT(1) NOT NULL DEFAULT 0,
 is_published TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE scholarship_required_diplomas (
 scholarship_id BIGINT UNSIGNED NOT NULL,
 diploma_name VARCHAR(120) NOT NULL,
 PRIMARY KEY(scholarship_id,diploma_name),
 CONSTRAINT fk_required_scholarship FOREIGN KEY(scholarship_id) REFERENCES scholarships(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE applications (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id BIGINT UNSIGNED NOT NULL,
 scholarship_id BIGINT UNSIGNED NOT NULL,
 status VARCHAR(40) NOT NULL DEFAULT 'Soumise',
 applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_app_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 CONSTRAINT fk_app_scholarship FOREIGN KEY(scholarship_id) REFERENCES scholarships(id) ON DELETE CASCADE,
 UNIQUE KEY unique_user_scholarship(user_id,scholarship_id)
) ENGINE=InnoDB;

CREATE TABLE contact_messages (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id BIGINT UNSIGNED NULL,
 name VARCHAR(160) NOT NULL,
 email VARCHAR(190) NOT NULL,
 subject VARCHAR(180) NOT NULL,
 message TEXT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_contact_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO diploma_catalog(diploma_name,sort_order) VALUES
('Baccalauréat',1),('BTS',2),('DUT',3),('Licence',4),('Bachelor',5),('Master',6),('Diplôme d’ingénieur',7),('Doctorat',8),('Autre diplôme équivalent',9);

INSERT INTO scholarships(title,country,level,field,funding,description,image_url,is_featured) VALUES
('Bourses d’études au Canada','Canada','Licence, Master, Doctorat','Informatique et ingénierie','Financement variable','Opportunités de démonstration pour des études au Canada. Les conditions exactes, la prise en charge et les dates limites doivent être vérifiées auprès de chaque organisme financeur.','https://images.unsplash.com/photo-1517935706615-2717063c2225?auto=format&fit=crop&w=900&q=85',0),
('Bourses d’études en France','France','Licence, Master, Doctorat','Sciences, informatique et gestion','Financement variable','Opportunités de démonstration pour des études en France. Les critères dépendent du programme, de l’établissement et de l’organisme financeur.','https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=900&q=85',1),
('Bourses d’études en Allemagne','Allemagne','Master, Doctorat','Sciences et ingénierie','Financement variable','Opportunités de démonstration pour des études en Allemagne. Vérifiez les exigences linguistiques, académiques et les dates auprès du programme concerné.','https://images.unsplash.com/photo-1560969184-10fe8719e047?auto=format&fit=crop&w=900&q=85',0);

INSERT INTO scholarship_required_diplomas(scholarship_id,diploma_name) VALUES
(1,'Baccalauréat'),(1,'Licence'),(1,'Master'),
(2,'Baccalauréat'),(2,'Licence'),(2,'Master'),
(3,'Licence'),(3,'Master');
