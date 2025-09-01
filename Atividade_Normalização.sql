
CREATE DATABASE Atividade_Normalizacao;
USE Atividade_Normalizacao;

CREATE TABLE Clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    cpf VARCHAR(14)
);

CREATE TABLE Telefones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero VARCHAR(15),
    cliente_id INT,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(id)
);

CREATE TABLE Vendedores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    cpf VARCHAR(14)
);

CREATE TABLE Carros (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    ano INT,
    cor VARCHAR(30)
);

CREATE TABLE Vendas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT,
    vendedor_id INT,
    carro_id INT,
    data_venda DATE,
    valor DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES Clientes(id),
    FOREIGN KEY (vendedor_id) REFERENCES Vendedores(id),
    FOREIGN KEY (carro_id) REFERENCES Carros(id)
);

INSERT INTO Clientes (nome, cpf) VALUES
('João Silva', '111.222.333-44'),
('Maria Santos', '222.333.444-55'),
('Pedro Oliveira', '333.444.555-66'),
('Ana Costa', '444.555.666-77'),
('Carlos Pereira', '555.666.777-88'),
('Juliana Almeida', '666.777.888-99'),
('Fernando Souza', '777.888.999-00'),
('Amanda Lima', '888.999.000-11'),
('Ricardo Martins', '999.000.111-22'),
('Patrícia Rocha', '000.111.222-33'),
('Bruno Carvalho', '123.456.789-00'),
('Camila Dias', '234.567.890-11'),
('Diego Ramos', '345.678.901-22'),
('Larissa Moreira', '456.789.012-33'),
('Gabriel Barbosa', '567.890.123-44');

INSERT INTO Telefones (numero, cliente_id) VALUES
('(11) 9999-8888', 1),
('(11) 9888-7777', 2),
('(11) 9777-6666', 3),
('(11) 9666-5555', 4),
('(11) 9555-4444', 5),
('(11) 9444-3333', 6),
('(11) 9333-2222', 7),
('(11) 9222-1111', 8),
('(11) 9111-0000', 9),
('(11) 9000-9999', 10),
('(11) 8999-8888', 11),
('(11) 8888-7777', 12),
('(11) 8777-6666', 13),
('(11) 8666-5555', 14),
('(11) 8555-4444', 15);

INSERT INTO Vendedores (nome, cpf) VALUES
('Carlos Mendes', '999.888.777-66'),
('Ana Paula', '888.777.666-55'),
('Roberto Alves', '777.666.555-44'),
('Sandra Nunes', '666.555.444-33'),
('Paulo Jorge', '555.444.333-22'),
('Lucia Helena', '444.333.222-11'),
('Marcos Vinicius', '333.222.111-00'),
('Cristina Dias', '222.111.000-99'),
('Felipe Costa', '111.000.999-88'),
('Renata Silva', '000.999.888-77'),
('Eduardo Santos', '987.654.321-00'),
('Vanessa Oliveira', '876.543.210-99'),
('Rodrigo Pereira', '765.432.109-88'),
('Tatiane Martins', '654.321.098-77'),
('Alexandre Rocha', '543.210.987-66');

INSERT INTO Carros (marca, modelo, ano, cor) VALUES
('Fiat', 'Uno', 2020, 'Vermelho'),
('Volkswagen', 'Gol', 2021, 'Preto'),
('Chevrolet', 'Onix', 2022, 'Branco'),
('Ford', 'Ka', 2020, 'Azul'),
('Hyundai', 'HB20', 2023, 'Prata'),
('Renault', 'Kwid', 2021, 'Verde'),
('Toyota', 'Corolla', 2022, 'Cinza'),
('Honda', 'Civic', 2023, 'Preto'),
('Fiat', 'Mobi', 2020, 'Branco'),
('Volkswagen', 'Polo', 2021, 'Vermelho'),
('Chevrolet', 'Prisma', 2022, 'Azul'),
('Ford', 'Fiesta', 2020, 'Prata'),
('Hyundai', 'Creta', 2023, 'Verde'),
('Renault', 'Sandero', 2021, 'Cinza'),
('Toyota', 'Etios', 2022, 'Preto');

INSERT INTO Vendas (cliente_id, vendedor_id, carro_id, data_venda, valor) VALUES
(1, 1, 1, '2024-01-15', 25000.00),
(2, 2, 2, '2024-01-16', 32000.00),
(3, 3, 3, '2024-01-17', 45000.00),
(4, 4, 4, '2024-01-18', 28000.00),
(5, 5, 5, '2024-01-19', 52000.00),
(6, 6, 6, '2024-01-20', 35000.00),
(7, 7, 7, '2024-01-21', 85000.00),
(8, 8, 8, '2024-01-22', 90000.00),
(9, 9, 9, '2024-01-23', 22000.00),
(10, 10, 10, '2024-01-24', 38000.00),
(11, 11, 11, '2024-01-25', 42000.00),
(12, 12, 12, '2024-01-26', 30000.00),
(13, 13, 13, '2024-01-27', 65000.00),
(14, 14, 14, '2024-01-28', 40000.00),
(15, 15, 15, '2024-01-29', 35000.00);