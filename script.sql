-- Criação do database e comando para usar o database criado
-- Por favor animal que for usar o MySQL, se for usar esse Schema leia os comentários pra não cometer outro crime
-- Se não for usar esse crie um outro database achados_perdidos2 ou achados_perdidos_noturno
CREATE DATABASE achados_perdidos;
USE achados_perdidos;

-- Criação da tabela de Itens.
CREATE TABLE itens(
    id INT AUTO_INCREMENT,

    titulo VARCHAR(100) NOT NULL,

    -- O nome correto é descricao, sem acento.
    -- Alguém resolveu inventar moda e escreveu "descricão",
    -- quebrando o cadastro inteiro. Parabéns, gênio.
    descricao TEXT,

    local_encontrado VARCHAR(100) NOT NULL,
    data_encontro DATE NOT NULL,

    status ENUM('Disponivel','Devolvido') NOT NULL DEFAULT 'Disponivel',

    -- Mantido em VARCHAR(100), como no projeto original.
    -- Os 8 caracteres extras da versão anterior foram uma
    -- contribuição completamente desnecessária.
    retirado_por VARCHAR(100) DEFAULT NULL,

    PRIMARY KEY (id)
);

-- Inserindo registros iniciais para testar a leitura (READ).
INSERT INTO itens (titulo, descricao, local_encontrado, data_encontro) VALUES
('Garrafa térmica azul','Marca Stanley com adesivo de foguete','Quadra de Esportes','2026-11-20'),
('Caderno de cálculo','Capa preta, espiral, sem nome','Laboratório 03','2026-11-21'),
('Casaco moletom cinza','Tamanho M, encontrado na cadeira','Auditório','2026-11-22'),
('Notebook Samsung','Notebook Samsung, Preto, Adesivo Hackatorion','Info 03','2026-11-23');

-- Conferência dos registros cadastrados.
SELECT * FROM itens;

-- Recado para o responsável pelas alterações anteriores:
-- Da próxima vez, aprenda a conferir o código antes de mexer.
-- Não precisa reinventar o banco de dados para se sentir útil.