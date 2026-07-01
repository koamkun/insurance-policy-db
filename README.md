# Insurance Policy Database (PostgreSQL)

Учебный pet-проект: реляционная база данных для учёта клиентов, транспортных средств, страховых полисов (ОСАГО/КАСКО) и платежей. Спроектирован по мотивам реальных бизнес-процессов страховой компании.

## Стек
- PostgreSQL 16
- Чистый SQL (DDL, DML, JOIN, агрегатные и оконные функции, представления)

## Структура репозитория

```
├── schema.sql       -- DDL: создание таблиц, ключей, ограничений, индексов
├── seed_data.sql     -- тестовые данные для проверки запросов
├── queries.sql        -- 12 примеров запросов разной сложности
└── README.md
```

## ER-диаграмма

```mermaid
erDiagram
    CLIENTS ||--o{ VEHICLES : owns
    CLIENTS ||--o{ POLICIES : holds
    AGENTS  ||--o{ POLICIES : issues
    VEHICLES ||--o{ POLICIES : insured_in
    POLICIES ||--o{ PAYMENTS : has

    CLIENTS {
        int client_id PK
        string full_name
        string phone
        string email
        date birth_date
        string city
    }
    AGENTS {
        int agent_id PK
        string full_name
        string phone
        date hire_date
    }
    VEHICLES {
        int vehicle_id PK
        int client_id FK
        string plate_number
        string brand
        string model
        int year
    }
    POLICIES {
        int policy_id PK
        int client_id FK
        int agent_id FK
        int vehicle_id FK
        string policy_type
        date start_date
        date end_date
        numeric price
        string status
    }
    PAYMENTS {
        int payment_id PK
        int policy_id FK
        numeric amount
        date payment_date
        string payment_method
    }
```

## Как запустить

```bash
createdb insurance_db
psql -d insurance_db -f schema.sql
psql -d insurance_db -f seed_data.sql
psql -d insurance_db -f queries.sql
```

## Что демонстрирует проект

- Проектирование схемы: первичные/внешние ключи, `CHECK`-ограничения, каскадное удаление
- `SELECT` с фильтрацией (`WHERE`, `BETWEEN`, диапазоны дат)
- `JOIN` (INNER, LEFT) между несколькими таблицами
- Агрегация: `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`, `MIN`/`MAX`
- Подзапросы (`NOT IN`)
- Оконные функции (`RANK() OVER`)
- `UPDATE` по условию
- Создание `VIEW` для часто используемой выборки
- Индексы для оптимизации выборок по внешним ключам и статусу

## Примеры запросов (из queries.sql)

- Полисы, истекающие в ближайшие 30 дней — для напоминания клиентам о продлении
- Клиенты с задолженностью по оплате полиса
- Рейтинг агентов по числу оформленных полисов и сумме сборов
- Средняя стоимость полиса по типу страхования

## Автор

Тимур Султанов — [tim.sultan20@gmail.com](mailto:tim.sultan20@gmail.com)
