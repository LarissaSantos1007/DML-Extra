
CREATE TABLE Cliente (
    id_cliente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_cliente VARCHAR(150) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);



CREATE TABLE Produto (
    id_produto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL
);



CREATE TABLE Pedido (
    id_pedido INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES Cliente(id_cliente),
    id_produto INTEGER NOT NULL REFERENCES Produto(id_produto),
    quantidade INTEGER NOT NULL,
    data_pedido DATE NOT NULL DEFAULT CURRENT_DATE
);




CREATE TABLE Cliente (
    id_cliente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_cliente VARCHAR(150) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);



CREATE TABLE Produto (
    id_produto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL
);



CREATE TABLE Pedido (
    id_pedido INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES Cliente(id_cliente),
    id_produto INTEGER NOT NULL REFERENCES Produto(id_produto),
    quantidade INTEGER NOT NULL,
    data_pedido DATE NOT NULL DEFAULT CURRENT_DATE
);

--- Tabela 1

INSERT INTO Cliente (nome_cliente, email, telefone) VALUES
('Ana Silva',       'ana.silva@example.com',       '(11) 99999-0001'),
('Bruno Oliveira',   'bruno.oliveira@example.com', '(11) 99999-0002'),
('Carla Pereira',    'carla.pereira@example.com',  '(21) 98888-0003'),
('Diego Martins',    'diego.martins@example.com',  '(31) 97777-0004'),
('Eva Rodrigues',    'eva.rodrigues@example.com',  '(41) 96666-0005');



INSERT INTO Pedido (id_cliente, id_produto, quantidade, data_pedido) VALUES
(1, 1, 2, '2025-11-25'), 
(2, 3, 1, '2025-11-24'), 
(3, 5, 3, '2025-11-20'),
(4, 2, 10, '2025-11-15'),
(5, 4, 1, DEFAULT);      



INSERT INTO Produto (nome_produto, preco_unitario) VALUES
('Caderno 100 folhas', 12.50),
('Caneta Esferográfica', 2.30),
('Mochila Escolar', 89.90),
('Estojo', 18.75),
('Livro Didático', 45.00);



INSERT INTO Pedido (id_cliente, id_produto, quantidade, data_pedido) VALUES
(1, 1, 2, '2025-11-25'), 
(2, 3, 1, '2025-11-24'), 
(3, 5, 3, '2025-11-20'),
(4, 2, 10, '2025-11-15'),
(5, 4, 1, DEFAULT);



ALTER TABLE Cliente
RENAME COLUMN telefone TO celular_cliente;


ALTER TABLE Produto
ADD COLUMN data_validade DATE;


ALTER TABLE Pedido
RENAME COLUMN quantidade TO quant_produto;


UPDATE Produto SET data_validade = '2026-12-31' WHERE id_produto = 1; 
UPDATE Produto SET data_validade = '2027-01-15' WHERE id_produto = 2;
UPDATE Produto SET data_validade = '2026-06-30' WHERE id_produto = 3;
UPDATE Produto SET data_validade = '2026-09-10' WHERE id_produto = 4; 
UPDATE Produto SET data_validade = '2027-03-20' WHERE id_produto = 5; 



INSERT INTO Produto (nome_produto, preco_unitario, data_validade) VALUES
('Lapiseira 0.7mm', 8.90, '2027-05-10'),
('Agenda 2026', 25.50, '2026-12-31'),
('Marca-texto Amarelo', 4.20, '2027-02-15');


DROP TABLE IF EXISTS Pedido CASCADE;
DROP TABLE IF EXISTS Produto CASCADE;
DROP TABLE IF EXISTS Cliente CASCADE;
