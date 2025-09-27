-- POSTGRESS
-- ===================================================================
-- SEÇÃO 1: CRIAÇÃO DAS TABELAS (CREATE TABLE)

CREATE TABLE Clientes (
    cliente_id SERIAL PRIMARY KEY,      -- ID único para cada cliente, gerado automaticamente.
    nome_completo VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL, -- O email deve ser único, para evitar cadastros duplicados.
    senha_hash VARCHAR(255) NOT NULL,   -- Em um sistema real, NUNCA guarde a senha em texto puro!
    data_cadastro TIMESTAMP WITH TIME ZONE DEFAULT NOW() -- Registra quando o cliente se cadastrou.
);

CREATE TABLE Pedidos (
    pedido_id SERIAL PRIMARY KEY,
    data_pedido TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status VARCHAR(50) NOT NULL CHECK (status IN ('Processando', 'Enviado', 'Entregue', 'Cancelado')), -- Garante que o status seja um dos valores válidos.
    valor_total DECIMAL(10, 2) NOT NULL, -- Valor total do pedido, com duas casas decimais.
    cliente_id INTEGER NOT NULL,      -- A chave estrangeira que conecta ao cliente.

    -- Definindo o relacionamento: um Pedido deve estar ligado a um Cliente que existe.
        FOREIGN KEY (cliente_id) 
        REFERENCES Clientes(cliente_id)
);


-- ===================================================================
-- SEÇÃO 2: INSERÇÃO DE DADOS (INSERT INTO)



INSERT INTO Clientes (nome_completo, email, senha_hash) VALUES
('Juliana Paes', 'ju.paes@email.com', 'senha_forte_123'),
('Márcio Garcia', 'marcio.g@email.com', 'outra_senha_456'),
('Larissa Manoela', 'lari.manoela@email.com', 'senha_segura_789'),
('Rodrigo Santoro', 'rodrigo.s@email.com', '123_abc_senha'),
('Bruno Gagliasso', 'bruno.g@email.com', 'gato_net_senha');


INSERT INTO Pedidos (cliente_id, valor_total, status) VALUES
(1, 149.90, 'Enviado'),      -- Pedido da Juliana
(2, 89.50, 'Processando'),   -- Pedido do Márcio
(1, 320.00, 'Entregue'),     -- Outro pedido da Juliana
(4, 55.25, 'Entregue'),      -- Pedido do Rodrigo
(2, 199.99, 'Enviado'),      -- Outro pedido do Márcio
(5, 75.00, 'Cancelado');     -- Pedido do Bruno


-- ===================================================================
-- SEÇÃO 3: CONSULTAS (SELECT)

-- CONSULTA 1 (WHERE): Encontrar todos os pedidos de um cliente específico (Juliana, id = 1).
SELECT pedido_id, valor_total, status, data_pedido FROM Pedidos WHERE cliente_id = 1;

-- CONSULTA 2 (WHERE): Listar os pedidos que ainda não foram entregues.

SELECT pedido_id, status FROM Pedidos WHERE status IN ('Processando', 'Enviado');

-- CONSULTA 3 (WHERE): Encontrar pedidos com valor acima de R$ 100,00.
SELECT pedido_id, valor_total FROM Pedidos WHERE valor_total > 100.00;


-- CONSULTA 4 (ORDER BY): Listar todos os pedidos, do mais caro para o mais barato.
SELECT pedido_id, valor_total, status FROM Pedidos ORDER BY valor_total DESC;


-- CONSULTA 5 (JOIN): Cruzar as tabelas para ver o nome do cliente em cada pedido.

SELECT
    Pedidos.pedido_id,
    Pedidos.data_pedido,
    Pedidos.valor_total,
    Pedidos.status,
    Clientes.nome_completo,
    Clientes.email
FROM
    Pedidos
JOIN
    Clientes ON Pedidos.cliente_id = Clientes.cliente_id;
