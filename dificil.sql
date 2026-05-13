CREATE TABLE cliente (
    id serial PRIMARY KEY,
    nome_cliente VARCHAR(255),
    data_nascimento VARCHAR(10)
);

CREATE TABLE servico (
    id serial PRIMARY KEY,
    servico VARCHAR(255),
    preco DECIMAL(10, 2)
);

CREATE TABLE agendamento (
    id serial PRIMARY KEY,
    data_agendamento VARCHAR(10),
    horario VARCHAR(5),
    id_cliente INT REFERENCES cliente(id) ON DELETE CASCADE,
    id_servico INT REFERENCES servico(id) ON DELETE CASCADE
);

INSERT INTO cliente (nome_cliente, data_nascimento) VALUES
    ('Marcos Coelho', '28-02-2000'),
    ('Vitor', '15-03-2001'),
    ('Eric', '22-07-1999');

INSERT INTO servico (servico, preco) VALUES
    ('Corte degradê', 50.00),
    ('Barba', 25.00),
    ('Corte + Barba', 70.00);

INSERT INTO agendamento (data_agendamento, horario, id_cliente, id_servico) VALUES
    ('13/05/2026', '10:30', 1, 1),
    ('13/05/2026', '11:00', 2, 2),
    ('13/05/2026', '11:30', 3, 3);