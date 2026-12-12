CREATE DATABASE IF NOT EXISTS regist_db;
USE regist_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'participant',
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS venues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venue_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity INT NOT NULL
);

CREATE TABLE IF NOT EXISTS workshops (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venue_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    category VARCHAR(80) NOT NULL,
    instructor VARCHAR(100) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    max_slots INT NOT NULL,
    FOREIGN KEY (venue_id) REFERENCES venues(id)
);

CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    workshop_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Registered',
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (workshop_id) REFERENCES workshops(id)
);

CREATE TABLE IF NOT EXISTS payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    registration_id INT NOT NULL UNIQUE,
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    reference_number VARCHAR(50) NULL,
    payment_date DATETIME NULL,
    FOREIGN KEY (registration_id) REFERENCES registrations(id)
);

INSERT INTO users (username, password, role, fullname, email, phone) VALUES
('admin', '$2y$10$PKidkJqIvdHC/bTk614XUuLCRMeuAcou4f0cYCL0lhWzGbWC4LV4S', 'admin', 'System Administrator', 'admin@school.edu.ph', '09170000001'),
('juandelacruz', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Juan Dela Cruz', 'juan@student.edu.ph', '09171234567'),
('mariaclara', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Maria Clara Santos', 'maria@student.edu.ph', '09182345678');

INSERT INTO venues (venue_name, location, capacity) VALUES
('Main Audio-Visual Auditorium', 'Building A, 2nd Floor', 80),
('Culinary & Baking Studio', 'Hospitality Wing, Room 104', 25),
('Community Function Hall', 'Social Center, Ground Floor', 60);

INSERT INTO workshops (venue_id, title, category, instructor, description, event_date, fee, max_slots) VALUES
(1, 'Teenage Pregnancy Awareness Workshop', 'Health & Youth Advocacy', 'Dr. Elena Mendoza, MD', 'Interactive seminar on reproductive health and youth support.', '2026-12-18', 0.00, 50),
(2, 'Pastries & Baking Workshop', 'Culinary Arts', 'Chef Marco Villanueva', 'Hands-on baking session for croissants, tarts, and artisan bread.', '2026-12-20', 950.00, 20),
(3, 'Basic First Aid & Emergency Response', 'Health & Safety', 'Nurse Patricia Gomez, RN', 'Practical training in CPR, wound care, and emergency response.', '2026-12-23', 300.00, 35),
(3, 'Personal Financial Literacy & Budgeting', 'Life Skills', 'Prof. Ramon Castillo, CPA', 'Learn practical saving habits and starter budgeting.', '2026-12-28', 250.00, 40);

INSERT INTO users (username, password, role, fullname, email, phone) VALUES
('andrea.aguilar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Andrea Aguilar', 'andrea.aguilar@student.edu.ph', '09277117777'),
('bianca.aguilar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Bianca Aguilar', 'bianca.aguilar@student.edu.ph', '09211215472'),
('mark.aguilar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mark Aguilar', 'mark.aguilar@student.edu.ph', '09450385280'),
('paolo.aguilar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Paolo Aguilar', 'paolo.aguilar@student.edu.ph', '09454148525'),
('christian.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Christian Aquino', 'christian.aquino@student.edu.ph', '09208885393'),
('daniel.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Daniel Aquino', 'daniel.aquino@student.edu.ph', '09206338750'),
('emmanuel.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Aquino', 'emmanuel.aquino@student.edu.ph', '09174743957'),
('jericho.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jericho Aquino', 'jericho.aquino@student.edu.ph', '09275131373'),
('jose.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jose Aquino', 'jose.aquino@student.edu.ph', '09273799075'),
('rafael.aquino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Rafael Aquino', 'rafael.aquino@student.edu.ph', '09181637265'),
('aileen.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Aileen Bautista', 'aileen.bautista@student.edu.ph', '09186761222'),
('clarisse.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Clarisse Bautista', 'clarisse.bautista@student.edu.ph', '09172972997'),
('dennis.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Dennis Bautista', 'dennis.bautista@student.edu.ph', '09272882001'),
('emmanuel.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Bautista', 'emmanuel.bautista@student.edu.ph', '09452633043'),
('jasmine.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jasmine Bautista', 'jasmine.bautista@student.edu.ph', '09218395486'),
('kristine.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kristine Bautista', 'kristine.bautista@student.edu.ph', '09190579868'),
('mariel.bautista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mariel Bautista', 'mariel.bautista@student.edu.ph', '09198288072'),
('francis.castillo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Francis Castillo', 'francis.castillo@student.edu.ph', '09550222791'),
('kevin.castillo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kevin Castillo', 'kevin.castillo@student.edu.ph', '09450588871'),
('arvin.cortez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Arvin Cortez', 'arvin.cortez@student.edu.ph', '09450334018'),
('bea.cortez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Bea Cortez', 'bea.cortez@student.edu.ph', '09358017598'),
('miguel.cortez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Miguel Cortez', 'miguel.cortez@student.edu.ph', '09558347887'),
('christian.cruz', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Christian Cruz', 'christian.cruz@student.edu.ph', '09453848372'),
('clarisse.dizon', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Clarisse Dizon', 'clarisse.dizon@student.edu.ph', '09281675136'),
('grace.dizon', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Grace Dizon', 'grace.dizon@student.edu.ph', '09183412524'),
('miguel.dizon', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Miguel Dizon', 'miguel.dizon@student.edu.ph', '09197316723'),
('aileen.domingo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Aileen Domingo', 'aileen.domingo@student.edu.ph', '09196865635'),
('mark.domingo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mark Domingo', 'mark.domingo@student.edu.ph', '09271505877'),
('vincent.domingo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Vincent Domingo', 'vincent.domingo@student.edu.ph', '09176589481'),
('john.evangelista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'John Evangelista', 'john.evangelista@student.edu.ph', '09183114402'),
('patricia.evangelista', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Patricia Evangelista', 'patricia.evangelista@student.edu.ph', '09212646288'),
('joel.fernandez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Joel Fernandez', 'joel.fernandez@student.edu.ph', '09557514026'),
('adrian.flores', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Adrian Flores', 'adrian.flores@student.edu.ph', '09184014193'),
('aileen.flores', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Aileen Flores', 'aileen.flores@student.edu.ph', '09184170586'),
('emmanuel.flores', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Flores', 'emmanuel.flores@student.edu.ph', '09219208312'),
('mark.flores', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mark Flores', 'mark.flores@student.edu.ph', '09210234483'),
('lorenzo.garcia', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Lorenzo Garcia', 'lorenzo.garcia@student.edu.ph', '09217824504'),
('lorraine.garcia', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Lorraine Garcia', 'lorraine.garcia@student.edu.ph', '09170088387'),
('maria.garcia', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Maria Garcia', 'maria.garcia@student.edu.ph', '09207167868'),
('ramon.garcia', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ramon Garcia', 'ramon.garcia@student.edu.ph', '09213353265'),
('joel.gonzales', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Joel Gonzales', 'joel.gonzales@student.edu.ph', '09172014620'),
('kristine.gonzales', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kristine Gonzales', 'kristine.gonzales@student.edu.ph', '09186849340'),
('mariel.gonzales', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mariel Gonzales', 'mariel.gonzales@student.edu.ph', '09352247045'),
('camille.guevarra', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Camille Guevarra', 'camille.guevarra@student.edu.ph', '09278530435'),
('dennis.guevarra', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Dennis Guevarra', 'dennis.guevarra@student.edu.ph', '09190561748'),
('jose.guevarra', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jose Guevarra', 'jose.guevarra@student.edu.ph', '09203801412'),
('danica.lim', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Danica Lim', 'danica.lim@student.edu.ph', '09289060443'),
('john.lim', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'John Lim', 'john.lim@student.edu.ph', '09189829657'),
('paolo.magno', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Paolo Magno', 'paolo.magno@student.edu.ph', '09194920868'),
('gabriel.manalo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Gabriel Manalo', 'gabriel.manalo@student.edu.ph', '09198890931'),
('katrina.manalo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Katrina Manalo', 'katrina.manalo@student.edu.ph', '09170251678'),
('paolo.manalo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Paolo Manalo', 'paolo.manalo@student.edu.ph', '09170837407'),
('clarisse.mendoza', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Clarisse Mendoza', 'clarisse.mendoza@student.edu.ph', '09188818174'),
('juan.mendoza', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Juan Mendoza', 'juan.mendoza@student.edu.ph', '09184333776'),
('mark.mendoza', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mark Mendoza', 'mark.mendoza@student.edu.ph', '09187409319'),
('ramon.mercado', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ramon Mercado', 'ramon.mercado@student.edu.ph', '09195449920'),
('sofia.mercado', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Sofia Mercado', 'sofia.mercado@student.edu.ph', '09350741374'),
('ana.navarro', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ana Navarro', 'ana.navarro@student.edu.ph', '09454777183'),
('emmanuel.navarro', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Navarro', 'emmanuel.navarro@student.edu.ph', '09211704718'),
('andrea.ocampo', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Andrea Ocampo', 'andrea.ocampo@student.edu.ph', '09354633191'),
('kristine.padilla', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kristine Padilla', 'kristine.padilla@student.edu.ph', '09198452984'),
('maria.padilla', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Maria Padilla', 'maria.padilla@student.edu.ph', '09185377602'),
('christian.panganiban', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Christian Panganiban', 'christian.panganiban@student.edu.ph', '09177764265'),
('clarisse.panganiban', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Clarisse Panganiban', 'clarisse.panganiban@student.edu.ph', '09285150556'),
('mark.panganiban', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mark Panganiban', 'mark.panganiban@student.edu.ph', '09183044516'),
('patricia.ramos', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Patricia Ramos', 'patricia.ramos@student.edu.ph', '09289156404'),
('john.reyes', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'John Reyes', 'john.reyes@student.edu.ph', '09180423468'),
('jasmine.rivera', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jasmine Rivera', 'jasmine.rivera@student.edu.ph', '09273560688'),
('patricia.rivera', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Patricia Rivera', 'patricia.rivera@student.edu.ph', '09201067924'),
('vincent.rivera', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Vincent Rivera', 'vincent.rivera@student.edu.ph', '09350822765'),
('ana.salazar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ana Salazar', 'ana.salazar@student.edu.ph', '09214446347'),
('camille.salazar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Camille Salazar', 'camille.salazar@student.edu.ph', '09456122138'),
('ramon.salazar', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ramon Salazar', 'ramon.salazar@student.edu.ph', '09358375762'),
('angel.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Angel Sison', 'angel.sison@student.edu.ph', '09453312581'),
('danica.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Danica Sison', 'danica.sison@student.edu.ph', '09273549306'),
('ethan.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ethan Sison', 'ethan.sison@student.edu.ph', '09286836450'),
('jasmine.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jasmine Sison', 'jasmine.sison@student.edu.ph', '09354952883'),
('juan.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Juan Sison', 'juan.sison@student.edu.ph', '09184366764'),
('mariel.sison', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Mariel Sison', 'mariel.sison@student.edu.ph', '09172067970'),
('ana.soriano', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ana Soriano', 'ana.soriano@student.edu.ph', '09186877313'),
('emmanuel.soriano', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Soriano', 'emmanuel.soriano@student.edu.ph', '09192817180'),
('joshua.tan', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Joshua Tan', 'joshua.tan@student.edu.ph', '09172390424'),
('kevin.tan', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kevin Tan', 'kevin.tan@student.edu.ph', '09456111489'),
('ana.tolentino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Ana Tolentino', 'ana.tolentino@student.edu.ph', '09206439008'),
('angel.tolentino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Angel Tolentino', 'angel.tolentino@student.edu.ph', '09217453783'),
('hazel.tolentino', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Hazel Tolentino', 'hazel.tolentino@student.edu.ph', '09453064003'),
('adrian.torres', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Adrian Torres', 'adrian.torres@student.edu.ph', '09356143653'),
('isabel.torres', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Isabel Torres', 'isabel.torres@student.edu.ph', '09350565630'),
('emmanuel.valdez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Emmanuel Valdez', 'emmanuel.valdez@student.edu.ph', '09218137343'),
('jasmine.valdez', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Jasmine Valdez', 'jasmine.valdez@student.edu.ph', '09207344197'),
('danica.velasco', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Danica Velasco', 'danica.velasco@student.edu.ph', '09552376092'),
('john.velasco', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'John Velasco', 'john.velasco@student.edu.ph', '09280309260'),
('rafael.velasco', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Rafael Velasco', 'rafael.velasco@student.edu.ph', '09172675112'),
('angel.villanueva', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Angel Villanueva', 'angel.villanueva@student.edu.ph', '09273287046'),
('kristine.villanueva', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kristine Villanueva', 'kristine.villanueva@student.edu.ph', '09275721014'),
('lorraine.villanueva', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Lorraine Villanueva', 'lorraine.villanueva@student.edu.ph', '09185618365'),
('joshua.yap', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Joshua Yap', 'joshua.yap@student.edu.ph', '09216107358'),
('kevin.yap', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Kevin Yap', 'kevin.yap@student.edu.ph', '09353557063'),
('isabel.zamora', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Isabel Zamora', 'isabel.zamora@student.edu.ph', '09280607104'),
('katrina.zamora', '$2y$10$x4HtUdwTPCCJQOgE28lQJ.mWys0p5CYaYegAka1LzkD6BnIwDui1G', 'participant', 'Katrina Zamora', 'katrina.zamora@student.edu.ph', '09201955459');
