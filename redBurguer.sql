-- CRIAR BANCO
CREATE DATABASE redburger;
USE redburger;

-- CATEGORIAS
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- PRODUTOS
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    imagem VARCHAR(255),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

-- INGREDIENTES
CREATE TABLE ingredientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- RELAÇÃO PRODUTO INGREDIENTE
CREATE TABLE produto_ingrediente (
    produto_id INT,
    ingrediente_id INT,
    PRIMARY KEY(produto_id, ingrediente_id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id),
    FOREIGN KEY (ingrediente_id) REFERENCES ingredientes(id)
);

-- CARRINHO
CREATE TABLE carrinho (
    id INT AUTO_INCREMENT PRIMARY KEY,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ITENS DO CARRINHO
CREATE TABLE carrinho_itens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    carrinho_id INT,
    produto_id INT,
    quantidade INT DEFAULT 1,
    observacao TEXT,
    FOREIGN KEY (carrinho_id) REFERENCES carrinho(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- ALTERAÇÕES DO ITEM (tirar ingrediente ou extra)
CREATE TABLE item_alteracoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT,
    ingrediente_id INT,
    tipo VARCHAR(20),
    FOREIGN KEY (item_id) REFERENCES carrinho_itens(id),
    FOREIGN KEY (ingrediente_id) REFERENCES ingredientes(id)
);

-- PEDIDOS (COMANDA)
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(50) DEFAULT 'recebido',
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ITENS DO PEDIDO
CREATE TABLE pedido_itens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    produto_id INT,
    quantidade INT,
    observacao TEXT,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- CATEGORIAS INICIAIS
INSERT INTO categorias (nome) VALUES
('Smash Burgers'),
('Burger Artesanal'),
('Burger Tradicional');

-- PRODUTOS
INSERT INTO produtos (nome, descricao, preco, categoria_id) VALUES
('Smash Simples', 'Hamburguer smash com queijo cheddar', 16.90, 1),
('Smash Duplo Cheddar', 'Dois hamburgueres smash com cheddar', 19.90, 1),
('Artesanal Clássico', 'Hamburguer artesanal com alface e tomate', 21.90, 2),
('Artesanal Cheddar Bacon', 'Hamburguer artesanal com cheddar e bacon', 24.90, 2),
('Burger Clássico', 'Hamburguer tradicional com alface e tomate', 21.90, 3),
('Burger Duplo', 'Dois hamburgueres tradicionais', 25.90, 3);

-- INGREDIENTES
INSERT INTO ingredientes (nome) VALUES
('Hamburguer'),
('Queijo Cheddar'),
('Bacon'),
('Alface'),
('Tomate'),
('Molho Especial');



select * from produtos

