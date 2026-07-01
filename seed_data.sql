-- ============================================================
-- Insurance Policy Database — Sample Data
-- ============================================================

INSERT INTO agents (full_name, phone, hire_date, city) VALUES
('Тимур Султанов', '+996700448095', '2024-06-01', 'Бишкек'),
('Айгуль Бекова', '+996555112233', '2023-03-15', 'Ош'),
('Данияр Кадыров', '+996700998877', '2022-11-10', 'Бишкек');

INSERT INTO clients (full_name, phone, email, birth_date, city) VALUES
('Нурлан Асанов', '+996700111222', 'nurlan.asanov@mail.com', '1990-04-12', 'Бишкек'),
('Жамиля Токтосунова', '+996555333444', 'jamilya.t@mail.com', '1985-07-23', 'Бишкек'),
('Эрлан Мамбетов', '+996700555666', 'erlan.m@mail.com', '1993-01-05', 'Ош'),
('Гульнара Иманалиева', '+996555777888', 'gulnara.i@mail.com', '1998-09-30', 'Бишкек'),
('Бакыт Осмонов', '+996700999000', 'bakyt.o@mail.com', '1979-12-18', 'Кара-Суу'),
('Салтанат Джумабекова', '+996555123456', 'saltanat.j@mail.com', '1995-06-02', 'Бишкек');

INSERT INTO vehicles (client_id, plate_number, brand, model, year, engine_volume) VALUES
(1, '01KG123ABC', 'Toyota', 'Camry', 2015, 2.5),
(2, '01KG456DEF', 'Honda', 'CR-V', 2018, 2.0),
(3, '02KG789GHI', 'Lexus', 'RX350', 2020, 3.5),
(4, '01KG321JKL', 'Hyundai', 'Tucson', 2019, 2.0),
(5, '03KG654MNO', 'Toyota', 'Land Cruiser', 2017, 4.5),
(6, '01KG987PQR', 'Kia', 'Sportage', 2021, 2.0);

INSERT INTO policies (client_id, agent_id, vehicle_id, policy_type, start_date, end_date, price, status) VALUES
(1, 1, 1, 'OSAGO', '2025-01-10', '2026-01-10', 2500.00, 'active'),
(2, 1, 2, 'OSAGO', '2025-03-05', '2026-03-05', 2500.00, 'active'),
(3, 2, 3, 'KASKO', '2024-06-15', '2025-06-15', 45000.00, 'expired'),
(4, 1, 4, 'OSAGO', '2025-11-01', '2026-11-01', 2700.00, 'active'),
(5, 3, 5, 'Green Card', '2025-05-20', '2025-08-20', 8000.00, 'expired'),
(6, 1, 6, 'OSAGO', '2026-02-01', '2027-02-01', 2600.00, 'active'),
(1, 1, 1, 'KASKO', '2024-01-10', '2025-01-10', 40000.00, 'cancelled');

INSERT INTO payments (policy_id, amount, payment_date, payment_method) VALUES
(1, 2500.00, '2025-01-10', 'card'),
(2, 1250.00, '2025-03-05', 'cash'),
(2, 1250.00, '2025-04-05', 'cash'),
(3, 45000.00, '2024-06-15', 'transfer'),
(4, 2700.00, '2025-11-01', 'card'),
(5, 8000.00, '2025-05-20', 'cash'),
(6, 2600.00, '2026-02-01', 'card'),
(7, 20000.00, '2024-01-10', 'transfer');
