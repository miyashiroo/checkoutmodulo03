CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    nome_cliente VARCHAR(150) NOT NULL
);

CREATE TABLE itens_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,

    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO produtos (nome, preco) VALUES
('Café Moccha', 10.00),
('Queijo Quente', 15.50),
('Cafézinho', 2.00);

INSERT INTO pedidos (nome_cliente) VALUES
('Rodrigo'),
('Shiro'),
('Shirão');

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 1);

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(2, 2, 1),
(2, 3, 1);

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(3, 1, 2);