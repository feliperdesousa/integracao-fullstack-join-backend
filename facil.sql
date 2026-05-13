create table cliente (
    id_cliente serial primary key,
    nome varchar(255)
);

create table pedido (
    id_pedido serial primary key,
    item varchar(255),
    valor decimal(10, 2),
    id_cliente int references cliente(id_cliente) on delete cascade
); 

insert into cliente (nome) values ('Vitor'), ('Eric'), ('Ale');
insert into pedido (item, valor, id_cliente) values ('mouse', 89.90, 1);
insert into pedido (item, valor, id_cliente) values ('caneca', 29.75, 2);
insert into pedido (item, valor, id_cliente) values ('ps5', 1000.00, 3);