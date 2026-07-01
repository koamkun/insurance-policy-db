-- ============================================================
-- Insurance Policy Database — Example Queries
-- Набор запросов для демонстрации навыков SQL
-- ============================================================

-- 1. Базовая выборка: все активные полисы
SELECT policy_id, policy_type, start_date, end_date, price
FROM policies
WHERE status = 'active';

-- 2. JOIN: полисы с именами клиентов и госномерами машин
SELECT
    p.policy_id,
    c.full_name AS client_name,
    v.plate_number,
    v.brand,
    v.model,
    p.policy_type,
    p.status
FROM policies p
JOIN clients  c ON p.client_id  = c.client_id
JOIN vehicles v ON p.vehicle_id = v.vehicle_id
ORDER BY p.policy_id;

-- 3. JOIN c агентом: сколько полисов оформил каждый агент
SELECT
    a.full_name AS agent_name,
    COUNT(p.policy_id) AS total_policies,
    SUM(p.price) AS total_amount
FROM agents a
LEFT JOIN policies p ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.full_name
ORDER BY total_policies DESC;

-- 4. Клиенты с более чем одним полисом (HAVING)
SELECT
    c.client_id,
    c.full_name,
    COUNT(p.policy_id) AS policy_count
FROM clients c
JOIN policies p ON c.client_id = p.client_id
GROUP BY c.client_id, c.full_name
HAVING COUNT(p.policy_id) > 1;

-- 5. Полисы, срок действия которых истекает в течение 30 дней
SELECT
    p.policy_id,
    c.full_name,
    c.phone,
    p.end_date
FROM policies p
JOIN clients c ON p.client_id = c.client_id
WHERE p.status = 'active'
  AND p.end_date BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '30 days';

-- 6. Полная сумма оплат по каждому полису (проверка на недоплату)
SELECT
    p.policy_id,
    p.price AS policy_price,
    COALESCE(SUM(pay.amount), 0) AS paid_amount,
    p.price - COALESCE(SUM(pay.amount), 0) AS remaining_balance
FROM policies p
LEFT JOIN payments pay ON p.policy_id = pay.policy_id
GROUP BY p.policy_id, p.price
ORDER BY remaining_balance DESC;

-- 7. Подзапрос: клиенты без единого действующего полиса
SELECT full_name, phone, city
FROM clients
WHERE client_id NOT IN (
    SELECT client_id FROM policies WHERE status = 'active'
);

-- 8. Средняя стоимость полиса по типу страхования
SELECT
    policy_type,
    COUNT(*) AS policies_count,
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM policies
GROUP BY policy_type
ORDER BY avg_price DESC;

-- 9. Доход по способу оплаты за конкретный период
SELECT
    payment_method,
    SUM(amount) AS total_income,
    COUNT(*) AS transactions_count
FROM payments
WHERE payment_date BETWEEN '2025-01-01' AND '2026-12-31'
GROUP BY payment_method
ORDER BY total_income DESC;

-- 10. Оконная функция: ранжирование клиентов по общей сумме оплат
SELECT
    c.full_name,
    SUM(pay.amount) AS total_paid,
    RANK() OVER (ORDER BY SUM(pay.amount) DESC) AS rank_by_payment
FROM clients c
JOIN policies p   ON c.client_id = p.client_id
JOIN payments pay ON p.policy_id = pay.policy_id
GROUP BY c.client_id, c.full_name;

-- 11. UPDATE: автоматически пометить просроченные полисы
UPDATE policies
SET status = 'expired'
WHERE end_date < CURRENT_DATE
  AND status = 'active';

-- 12. Представление (VIEW) для быстрого доступа к активным полисам с данными клиента
CREATE OR REPLACE VIEW active_policies_view AS
SELECT
    p.policy_id,
    c.full_name AS client_name,
    c.phone,
    v.plate_number,
    p.policy_type,
    p.start_date,
    p.end_date,
    p.price
FROM policies p
JOIN clients  c ON p.client_id  = c.client_id
JOIN vehicles v ON p.vehicle_id = v.vehicle_id
WHERE p.status = 'active';

-- Пример использования представления:
-- SELECT * FROM active_policies_view ORDER BY end_date;
