import Fastify from 'fastify';
import cors from '@fastify/cors';
import { Pool } from 'pg';


const facil = new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'facil',
    password: 'senai',
    port: 5432
});

const medio = new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'medio',
    password: 'senai',
    port: 5432
});

const dificil = new Pool({
    user: 'postgres',
    host: 'localhost',
    database: 'dificil',
    password: 'senai',
    port: 5432
});

const servidor = Fastify();
servidor.register(cors);


servidor.get('/facil', async (request, reply) => {
    const resultado = await facil.query(
        `select
            c.nome AS pessoa,
            p.item,
            p.valor AS preco
        FROM
            pedido p
        JOIN
            cliente c ON c.id_cliente = p.id_cliente`
    );
    return resultado.rows;
});


servidor.get('/medio', async (request, reply) => {
    const resultado = await medio.query(
        `SELECT
            p.nome_produto,
            c.nome_categoria,
            p.preco_custo,
            p.preco_venda,
            (p.preco_venda - p.preco_custo) AS lucro
        FROM
            produto p
        JOIN
            categoria c ON c.id = p.id_categoria`
    );
    return resultado.rows;
});


servidor.get('/dificil', async (request, reply) => {
    const resultado = await dificil.query(
        `SELECT
            c.nome_cliente,
            c.data_nascimento,
            s.servico,
            s.preco,
            a.data_agendamento,
            a.horario
        FROM
            agendamento a
        JOIN
            cliente c ON c.id = a.id_cliente
        JOIN
            servico s ON s.id = a.id_servico`
    );
    return resultado.rows;
});


servidor.listen({
    port: 3000
});