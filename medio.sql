CREATE TABLE categoria (
    id serial PRIMARY KEY,
    nome_categoria VARCHAR(255)
);

CREATE TABLE produto (
    id serial PRIMARY KEY,
    nome_produto VARCHAR(255),
    preco_custo DECIMAL(10, 2),
    preco_venda DECIMAL(10, 2),
    id_categoria INT REFERENCES categoria(id) ON DELETE CASCADE
);

INSERT INTO categoria (nome_categoria) VALUES 
    ('Periféricos'), 
    ('Hardware'), 
    ('Acessórios');

INSERT INTO produto (nome_produto, preco_custo, preco_venda, id_categoria) VALUES
    ('Teclado Mecânico', 150.00, 280.00, 1),
    ('Mouse Gamer', 80.00, 160.00, 1),
    ('Placa de Vídeo', 900.00, 1500.00, 2),
    ('Memória RAM 16GB', 200.00, 380.00, 2),
    ('Cabo HDMI', 15.00, 45.00, 3);