-- Criação dos bancos
CREATE DATABASE IF NOT EXISTS `order`;
CREATE DATABASE IF NOT EXISTS `payment`;

-- Configuração do banco ORDER
USE `order`;

CREATE TABLE IF NOT EXISTS products (
    code VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10, 2)
);

-- Insere dados iniciais se a tabela estiver vazia
INSERT IGNORE INTO products (code, name, price) VALUES 
('P1', 'Teclado Mecanico', 250.00),
('P2', 'Mouse Gamer', 120.00),
('P3', 'Monitor 144Hz', 1100.00);

-- Configuração do banco PAYMENT (opcional, o GORM geralmente cria as tabelas)
USE `payment`;