-- =============================================
-- 1. СОЗДАНИЕ И ВЫБОР БАЗЫ ДАННЫХ (T-SQL)
-- =============================================
IF DB_ID('hospital') IS NULL
BEGIN
    CREATE DATABASE hospital;
END
GO

USE hospital;
GO

-- =============================================
-- 2. УДАЛЕНИЕ ТАБЛИЦ (безопасный способ для SQL Server)
-- =============================================
IF OBJECT_ID('dbo.DOCTOR_ROOMS', 'U') IS NOT NULL DROP TABLE dbo.DOCTOR_ROOMS;
IF OBJECT_ID('dbo.MEDICINE_STOCK', 'U') IS NOT NULL DROP TABLE dbo.MEDICINE_STOCK;
IF OBJECT_ID('dbo.TREATMENT_COURSES', 'U') IS NOT NULL DROP TABLE dbo.TREATMENT_COURSES;
IF OBJECT_ID('dbo.DIAGNOSES', 'U') IS NOT NULL DROP TABLE dbo.DIAGNOSES;
IF OBJECT_ID('dbo.PATIENTS', 'U') IS NOT NULL DROP TABLE dbo.PATIENTS;
IF OBJECT_ID('dbo.ROOMS', 'U') IS NOT NULL DROP TABLE dbo.ROOMS;
IF OBJECT_ID('dbo.DEPARTMENTS', 'U') IS NOT NULL DROP TABLE dbo.DEPARTMENTS;
IF OBJECT_ID('dbo.DOCTORS', 'U') IS NOT NULL DROP TABLE dbo.DOCTORS;
IF OBJECT_ID('dbo.MEDICINES', 'U') IS NOT NULL DROP TABLE dbo.MEDICINES;
GO

-- =============================================
-- 3. СОЗДАНИЕ ТАБЛИЦ (синтаксис SQL Server)
-- =============================================

CREATE TABLE DOCTORS (
    doctor_id INT PRIMARY KEY IDENTITY(1,1),
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    specialty NVARCHAR(100),
    category NVARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    experience_years INT
);

CREATE TABLE DEPARTMENTS (
    department_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    building NVARCHAR(50),
    floor INT,
    phone VARCHAR(20),
    head_doctor_id INT,
    FOREIGN KEY (head_doctor_id) REFERENCES DOCTORS(doctor_id)
);

CREATE TABLE ROOMS (
    room_id INT PRIMARY KEY IDENTITY(1,1),
    department_id INT NOT NULL,
    room_number NVARCHAR(20) NOT NULL,
    capacity INT,
    doctor_id INT,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENTS(department_id),
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id)
);

CREATE TABLE PATIENTS (
    patient_id INT PRIMARY KEY IDENTITY(1,1),
    full_name NVARCHAR(150) NOT NULL,
    birth_date DATE,
    phone VARCHAR(20),
    address NVARCHAR(200),
    policy_number VARCHAR(30),
    room_id INT,
    doctor_id INT,
    FOREIGN KEY (room_id) REFERENCES ROOMS(room_id),
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id)
);

CREATE TABLE DIAGNOSES (
    diagnosis_id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT NOT NULL,
    icd_code VARCHAR(20) NOT NULL,
    description NVARCHAR(MAX),
    diagnosis_date DATE,
    FOREIGN KEY (patient_id) REFERENCES PATIENTS(patient_id)
);

CREATE TABLE MEDICINES (
    medicine_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(150) NOT NULL,
    form NVARCHAR(50),
    manufacturer NVARCHAR(100),
    unit_of_measure NVARCHAR(30)
);

CREATE TABLE TREATMENT_COURSES (
    course_id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage NVARCHAR(50),
    application_type NVARCHAR(50),
    start_date DATE,
    end_date DATE,
    status NVARCHAR(30),
    FOREIGN KEY (patient_id) REFERENCES PATIENTS(patient_id),
    FOREIGN KEY (medicine_id) REFERENCES MEDICINES(medicine_id)
);

CREATE TABLE MEDICINE_STOCK (
    stock_id INT PRIMARY KEY IDENTITY(1,1),
    medicine_id INT NOT NULL,
    quantity INT,
    expiration_date DATE,
    batch_number NVARCHAR(50),
    FOREIGN KEY (medicine_id) REFERENCES MEDICINES(medicine_id)
);

CREATE TABLE DOCTOR_ROOMS (
    id INT PRIMARY KEY IDENTITY(1,1),
    doctor_id INT NOT NULL,
    room_id INT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id),
    FOREIGN KEY (room_id) REFERENCES ROOMS(room_id)
);
GO

-- =============================================
-- 4. ЗАПОЛНЕНИЕ ДАННЫМИ
-- =============================================

INSERT INTO DOCTORS (first_name, last_name, specialty, category, phone, email, experience_years) VALUES
(N'Иван', N'Петров', N'Терапия', N'Высшая', '+7-900-111-1111', 'petrov@hospital.ru', 15),
(N'Мария', N'Сидорова', N'Хирургия', N'Первая', '+7-900-222-2222', 'sidorova@hospital.ru', 10),
(N'Алексей', N'Козлов', N'Неврология', N'Высшая', '+7-900-333-3333', 'kozlov@hospital.ru', 20),
(N'Елена', N'Новикова', N'Кардиология', N'Высшая', '+7-900-444-4444', 'novikova@hospital.ru', 18),
(N'Дмитрий', N'Морозов', N'Ортопедия', N'Первая', '+7-900-555-5555', 'morozov@hospital.ru', 8),
(N'Ольга', N'Волкова', N'Педиатрия', N'Высшая', '+7-900-666-6666', 'volkova@hospital.ru', 12),
(N'Сергей', N'Лебедев', N'Урология', N'Вторая', '+7-900-777-7777', 'lebedev@hospital.ru', 5),
(N'Наталья', N'Соколова', N'Эндокринология', N'Первая', '+7-900-888-8888', 'sokolova@hospital.ru', 9);

INSERT INTO DEPARTMENTS (name, building, floor, phone, head_doctor_id) VALUES
(N'Терапевтическое', N'Корпус А', 2, '+7-900-100-0001', 1),
(N'Хирургическое', N'Корпус Б', 3, '+7-900-100-0002', 2),
(N'Неврологическое', N'Корпус А', 3, '+7-900-100-0003', 3),
(N'Кардиологическое', N'Корпус В', 1, '+7-900-100-0004', 4),
(N'Педиатрическое', N'Корпус Б', 1, '+7-900-100-0005', 6),
(N'Эндокринологическое', N'Корпус А', 4, '+7-900-100-0006', 8);

INSERT INTO ROOMS (department_id, room_number, capacity, doctor_id) VALUES
(1, '201', 4, 1), (1, '202', 3, 1), (2, '301', 2, 2), (2, '302', 4, 2),
(3, '303', 3, 3), (4, '101', 2, 4), (4, '102', 4, 4), (5, '103', 6, 6),
(5, '104', 4, 6), (6, '401', 3, 8);

INSERT INTO PATIENTS (full_name, birth_date, phone, address, policy_number, room_id, doctor_id) VALUES
(N'Анна Михайлова', '1985-03-15', '+7-911-111-1111', N'ул. Ленина, д.10, кв.5', '1234567890', 1, 1),
(N'Борис Николаев', '1970-07-22', '+7-911-222-2222', N'пр. Мира, д.25, кв.12', '2345678901', 2, 1),
(N'Виктория Орлова', '1992-11-08', '+7-911-333-3333', N'ул. Гагарина, д.7, кв.3', '3456789012', 3, 2),
(N'Геннадий Попов', '1965-01-30', '+7-911-444-4444', N'ул. Садовая, д.18, кв.8', '4567890123', 4, 2),
(N'Дарья Кузнецова', '2000-05-14', '+7-911-555-5555', N'пер. Лесной, д.3, кв.1', '5678901234', 5, 3),
(N'Евгений Смирнов', '1978-09-03', '+7-911-666-6666', N'ул. Центральная, д.42, кв.15', '6789012345', 6, 4),
(N'Жанна Федорова', '1988-12-20', '+7-911-777-7777', N'ул. Парковая, д.9, кв.22', '7890123456', 7, 4),
(N'Игорь Васильев', '1995-04-11', '+7-911-888-8888', N'бул. Победы, д.55, кв.7', '8901234567', 8, 6),
(N'Ксения Белова', '1982-08-27', '+7-911-999-9999', N'ул. Школьная, д.14, кв.19', '9012345678', 9, 6),
(N'Леонид Тихонов', '1955-06-16', '+7-911-000-0000', N'ул. Набережная, д.31, кв.4', '0123456789', 10, 8);

INSERT INTO DIAGNOSES (patient_id, icd_code, description, diagnosis_date) VALUES
(1, 'J06.9', N'Острая инфекция верхних дыхательных путей неуточнённая', '2026-11-20'),
(2, 'I10', N'Эссенциальная гипертензия', '2026-11-18'),
(3, 'S72.0', N'Перелом шейки бедра', '2026-11-25'),
(4, 'K21.0', N'Гастроэзофагеальный рефлюкс с эзофагитом', '2026-11-15'),
(5, 'G43.9', N'Мигрень неуточнённая', '2026-11-28'),
(6, 'I25.1', N'Атеросклеротическая болезнь сердца', '2026-11-22'),
(7, 'E11.9', N'Сахарный диабет 2 типа без осложнений', '2026-11-19'),
(8, 'J18.9', N'Пневмония неуточнённая', '2026-11-30'),
(9, 'M54.5', N'Боль в пояснице', '2026-12-01'),
(10, 'N18.3', N'Хроническая болезнь почек, стадия 3', '2026-11-10');

INSERT INTO MEDICINES (name, form, manufacturer, unit_of_measure) VALUES
(N'Амоксициллин', N'Капсулы 500мг', N'Фармстандарт', N'упаковка'),
(N'Эналаприл', N'Таблетки 10мг', N'Вертекс', N'упаковка'),
(N'Ибупрофен', N'Таблетки 400мг', N'Борисовский ЗМП', N'упаковка'),
(N'Омепразол', N'Капсулы 20мг', N'Изварино Фарма', N'упаковка'),
(N'Суматриптан', N'Таблетки 50мг', N'Гедеон Рихтер', N'упаковка'),
(N'Аторвастатин', N'Таблетки 20мг', N'Изарино Фарма', N'упаковка'),
(N'Метформин', N'Таблетки 500мг', N'Канонфарма', N'упаковка'),
(N'Азитромицин', N'Капсулы 250мг', N'Вертекс', N'упаковка'),
(N'Диклофенак', N'Гель 1%', N'Нижфарм', N'тюбик'),
(N'Фуросемид', N'Таблетки 40мг', N'Борисовский ЗМП', N'упаковка');

INSERT INTO TREATMENT_COURSES (patient_id, medicine_id, dosage, application_type, start_date, end_date, status) VALUES
(1, 1, N'500мг 3 раза/день', N'Перорально', '2026-11-20', '2026-11-27', N'Завершён'),
(2, 2, N'10мг 2 раза/день', N'Перорально', '2026-11-18', NULL, N'Активен'),
(3, 3, N'400мг 3 раза/день', N'Перорально', '2026-11-25', '2026-12-05', N'Активен'),
(4, 4, N'20мг 1 раз/день', N'Перорально', '2026-11-15', NULL, N'Активен'),
(5, 5, N'50мг при приступе', N'Перорально', '2026-11-28', NULL, N'Активен'),
(6, 6, N'20мг 1 раз/день', N'Перорально', '2026-11-22', NULL, N'Активен'),
(7, 7, N'500мг 2 раза/день', N'Перорально', '2026-11-19', NULL, N'Активен'),
(8, 8, N'250мг 1 раз/день', N'Перорально', '2026-11-30', '2026-12-03', N'Активен'),
(9, 9, N'Наносить 2-3 раза/день', N'Наружно', '2026-12-01', NULL, N'Активен'),
(10, 10, N'40мг утром', N'Перорально', '2026-11-10', NULL, N'Активен');

INSERT INTO MEDICINE_STOCK (medicine_id, quantity, expiration_date, batch_number) VALUES
(1, 150, '2028-06-30', 'AMX-2026-001'),
(2, 200, '2027-12-31', 'ENL-2026-005'),
(3, 300, '2028-03-15', 'IBU-2026-012'),
(4, 180, '2027-09-20', 'OMP-2026-008'),
(5, 80, '2028-01-10', 'SUM-2026-003'),
(6, 250, '2027-11-25', 'ATR-2026-007'),
(7, 400, '2028-08-14', 'MET-2026-015'),
(8, 120, '2027-07-30', 'AZI-2026-004'),
(9, 90, '2028-05-22', 'DIC-2026-009'),
(10, 160, '2027-10-18', 'FUR-2026-006');

INSERT INTO DOCTOR_ROOMS (doctor_id, room_id) VALUES
(1, 1), (1, 2), (2, 3), (2, 4), (3, 5),
(4, 6), (4, 7), (6, 8), (6, 9), (8, 10);
GO