-- ============================================================
-- Insurance Policy Database — Schema (PostgreSQL)
-- Учебная база данных для учёта страховых полисов (ОСАГО)
-- ============================================================

DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS policies CASCADE;
DROP TABLE IF EXISTS vehicles CASCADE;
DROP TABLE IF EXISTS agents CASCADE;
DROP TABLE IF EXISTS clients CASCADE;

-- Клиенты
CREATE TABLE clients (
    client_id     SERIAL PRIMARY KEY,
    full_name     VARCHAR(150) NOT NULL,
    phone         VARCHAR(20)  NOT NULL,
    email         VARCHAR(150),
    birth_date    DATE,
    city          VARCHAR(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Агенты
CREATE TABLE agents (
    agent_id      SERIAL PRIMARY KEY,
    full_name     VARCHAR(150) NOT NULL,
    phone         VARCHAR(20),
    hire_date     DATE,
    city          VARCHAR(100)
);

-- Транспортные средства
CREATE TABLE vehicles (
    vehicle_id    SERIAL PRIMARY KEY,
    client_id     INTEGER NOT NULL REFERENCES clients(client_id) ON DELETE CASCADE,
    plate_number  VARCHAR(15) NOT NULL,
    brand         VARCHAR(50),
    model         VARCHAR(50),
    year          INTEGER,
    engine_volume NUMERIC(3,1)
);

-- Полисы
CREATE TABLE policies (
    policy_id     SERIAL PRIMARY KEY,
    client_id     INTEGER NOT NULL REFERENCES clients(client_id) ON DELETE CASCADE,
    agent_id      INTEGER REFERENCES agents(agent_id) ON DELETE SET NULL,
    vehicle_id    INTEGER NOT NULL REFERENCES vehicles(vehicle_id) ON DELETE CASCADE,
    policy_type   VARCHAR(20) NOT NULL CHECK (policy_type IN ('OSAGO', 'KASKO', 'Green Card')),
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL,
    price         NUMERIC(10,2) NOT NULL,
    status        VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'expired', 'cancelled')),
    CHECK (end_date > start_date)
);

-- Платежи
CREATE TABLE payments (
    payment_id     SERIAL PRIMARY KEY,
    policy_id      INTEGER NOT NULL REFERENCES policies(policy_id) ON DELETE CASCADE,
    amount         NUMERIC(10,2) NOT NULL,
    payment_date   DATE NOT NULL,
    payment_method VARCHAR(20) CHECK (payment_method IN ('cash', 'card', 'transfer'))
);

-- Индексы для ускорения частых выборок
CREATE INDEX idx_policies_client_id ON policies(client_id);
CREATE INDEX idx_policies_status ON policies(status);
CREATE INDEX idx_payments_policy_id ON payments(policy_id);
CREATE INDEX idx_vehicles_client_id ON vehicles(client_id);
