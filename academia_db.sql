CREATE DATABASE IF NOT EXISTS academia_db
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;

USE academia_db;

CREATE TABLE ADMINISTRADOR (
    id_administrador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    perfil VARCHAR(50) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE EXERCICIO (
    id_exercicio INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    grupo_muscular VARCHAR(50) NOT NULL,
    id_administrador INT NOT NULL,
    CONSTRAINT fk_exercicio_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE ROLETA (
    id_roleta INT AUTO_INCREMENT PRIMARY KEY,
    localizacao VARCHAR(100) NOT NULL,
    id_administrador INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_roleta_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE ALUNO (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    senha_hash VARCHAR(255) NOT NULL
);

CREATE TABLE INSTRUTOR (
    id_instrutor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cref VARCHAR(20) NOT NULL UNIQUE,
    id_administrador INT NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT fk_instrutor_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE CATEGORIA_SERVICO (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    id_administrador INT NOT NULL,
    CONSTRAINT fk_cat_servico_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE AREA (
    id_area INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    capacidade_maxima INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    id_administrador INT NOT NULL,
    CONSTRAINT fk_area_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE ACESSO (
    id_acesso INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_roleta INT NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_movimento VARCHAR(20) NOT NULL, -- Ex: 'ENTRADA', 'SAIDA'
    autorizado BOOLEAN NOT NULL,
    CONSTRAINT fk_acesso_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
    CONSTRAINT fk_acesso_roleta FOREIGN KEY (id_roleta) REFERENCES ROLETA(id_roleta)
);

CREATE TABLE SERIE_MUSCULACAO (
    id_serie INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_instrutor INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    data_inicio DATE NOT NULL,
    id_administrador INT NOT NULL,
    data_validade DATE NOT NULL,
    CONSTRAINT fk_serie_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
    CONSTRAINT fk_serie_instrutor FOREIGN KEY (id_instrutor) REFERENCES INSTRUTOR(id_instrutor),
    CONSTRAINT fk_serie_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE SERIE_EXERCICIO (
    id_serie INT NOT NULL,
    id_exercicio INT NOT NULL,
    ordem INT NOT NULL,
    series INT NOT NULL,
    repeticoes INT NOT NULL,
    carga_kg DECIMAL(6,2),
    PRIMARY KEY (id_serie, id_exercicio),
    CONSTRAINT fk_se_serie FOREIGN KEY (id_serie) REFERENCES SERIE_MUSCULACAO(id_serie) ON DELETE CASCADE,
    CONSTRAINT fk_se_exercicio FOREIGN KEY (id_exercicio) REFERENCES EXERCICIO(id_exercicio)
);

CREATE TABLE MATRICULA (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_matricula DATE NOT NULL,
    data_validade DATE NOT NULL,
    status VARCHAR(30) NOT NULL, -- Ex: 'ATIVA', 'INADIMPLENTE', 'CANCELADA'
    CONSTRAINT fk_matricula_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
);

CREATE TABLE PAGAMENTO (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    data_pagamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(50) NOT NULL,
    status VARCHAR(30) NOT NULL, -- Ex: 'PAGO', 'PENDENTE', 'ESTORNADO'
    CONSTRAINT fk_pagamento_matricula FOREIGN KEY (id_matricula) REFERENCES MATRICULA(id_matricula)
);

CREATE TABLE AVALIACAO_FISICA (
    id_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_instrutor INT NOT NULL,
    data_hora_agendada DATETIME NOT NULL,
    status VARCHAR(30) NOT NULL,
    peso DECIMAL(5,2),
    altura DECIMAL(4,2),
    percentual_gordura DECIMAL(5,2),
    CONSTRAINT fk_avaliacao_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
    CONSTRAINT fk_avaliacao_instrutor FOREIGN KEY (id_instrutor) REFERENCES INSTRUTOR(id_instrutor)
);

CREATE TABLE SERVICO (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL, -- Tipado como INT para respeitar a integridade referencial com CATEGORIA_SERVICO
    descricao VARCHAR(255),
    valor_mensal DECIMAL(10,2) NOT NULL,
    id_administrador INT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_servico_categoria FOREIGN KEY (id_categoria) REFERENCES CATEGORIA_SERVICO(id_categoria),
    CONSTRAINT fk_servico_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE MATRICULA_SERVICO (
    id_matricula INT NOT NULL,
    id_servico INT NOT NULL,
    valor_contratado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_matricula, id_servico),
    CONSTRAINT fk_ms_matricula FOREIGN KEY (id_matricula) REFERENCES MATRICULA(id_matricula) ON DELETE CASCADE,
    CONSTRAINT fk_ms_servico FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
);

CREATE TABLE AULA (
    id_aula INT AUTO_INCREMENT PRIMARY KEY,
    id_servico INT NOT NULL,
    id_instrutor INT NOT NULL,
    id_area INT NOT NULL,
    data_hora DATETIME NOT NULL,
    duracao_minutos INT NOT NULL,
    capacidade INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    id_administrador INT NOT NULL,
    CONSTRAINT fk_aula_servico FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico),
    CONSTRAINT fk_aula_instrutor FOREIGN KEY (id_instrutor) REFERENCES INSTRUTOR(id_instrutor),
    CONSTRAINT fk_aula_area FOREIGN KEY (id_area) REFERENCES AREA(id_area),
    CONSTRAINT fk_aula_admin FOREIGN KEY (id_administrador) REFERENCES ADMINISTRADOR(id_administrador)
);

CREATE TABLE INSCRICAO_AULA (
    id_aula INT NOT NULL,
    id_aluno INT NOT NULL,
    data_inscricao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_aula, id_aluno),
    CONSTRAINT fk_ia_aula FOREIGN KEY (id_aula) REFERENCES AULA(id_aula) ON DELETE CASCADE,
    CONSTRAINT fk_ia_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
);