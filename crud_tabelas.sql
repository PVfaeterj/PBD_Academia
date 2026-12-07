USE academia_db;

-- ADMINISTRADOR
INSERT INTO ADMINISTRADOR (nome, cpf, email, senha_hash, perfil, ativo) 
VALUES ('Carlos Silva', '111.222.333-44', 'carlos@academia.com', 'hash_abc123', 'GERENTE', TRUE);

UPDATE ADMINISTRADOR SET perfil = 'DIRETOR', ativo = TRUE WHERE id_administrador = 1;

DELETE FROM ADMINISTRADOR WHERE id_administrador = 1;

SELECT id_administrador, nome, cpf, email, perfil, ativo FROM ADMINISTRADOR WHERE ativo = TRUE;

-- EXERCICIO
INSERT INTO EXERCICIO (nome, grupo_muscular, id_administrador) 
VALUES ('Supino Reto', 'Peitoral', 1);

UPDATE EXERCICIO SET grupo_muscular = 'Peitoral Maior' WHERE id_exercicio = 1;

DELETE FROM EXERCICIO WHERE id_exercicio = 1;

SELECT * FROM EXERCICIO WHERE grupo_muscular = 'Peitoral';

-- ROLETA
INSERT INTO ROLETA (localizacao, id_administrador, status) 
VALUES ('Recepção Principal - Entrada 1', 1, 'ATIVA');

UPDATE ROLETA SET status = 'MANUTENCAO' WHERE id_roleta = 1;

DELETE FROM ROLETA WHERE id_roleta = 1;

SELECT * FROM ROLETA WHERE status = 'ATIVA';

-- ALUNO
INSERT INTO ALUNO (nome, cpf, data_nascimento, email, telefone, senha_hash) 
VALUES ('Mariana Costa', '555.666.777-88', '1998-05-14', 'mariana@email.com', '(21) 99999-8888', 'hash_xyz789');

UPDATE ALUNO SET telefone = '(21) 98888-7777', email = 'mariana.costa@email.com' WHERE id_aluno = 1;

DELETE FROM ALUNO WHERE id_aluno = 1;

SELECT id_aluno, nome, cpf, data_nascimento, email, telefone FROM ALUNO WHERE nome LIKE '%Mariana%';

-- INSTRUTOR
INSERT INTO INSTRUTOR (nome, cref, id_administrador, email) 
VALUES ('Rafael Souza', '123456-G/RJ', 1, 'rafael.personal@academia.com');

UPDATE INSTRUTOR SET email = 'rafael.souza@academia.com' WHERE id_instrutor = 1;

DELETE FROM INSTRUTOR WHERE id_instrutor = 1;

SELECT * FROM INSTRUTOR;

-- CATEGORIA_SERVICO
INSERT INTO CATEGORIA_SERVICO (nome, descricao, ativo, id_administrador) 
VALUES ('Aulas Coletivas', 'Modalidades em grupo como Spinning, Zumba e Funcional', TRUE, 1);

UPDATE CATEGORIA_SERVICO SET ativo = FALSE WHERE id_categoria = 1;

DELETE FROM CATEGORIA_SERVICO WHERE id_categoria = 1;

SELECT * FROM CATEGORIA_SERVICO WHERE ativo = TRUE;

-- AREA
INSERT INTO AREA (nome, capacidade_maxima, status, id_administrador) 
VALUES ('Sala de Spinning', 25, 'DISPONIVEL', 1);

UPDATE AREA SET capacidade_maxima = 30 WHERE id_area = 1;

DELETE FROM AREA WHERE id_area = 1;

SELECT * FROM AREA WHERE status = 'DISPONIVEL';

-- ACESSO
INSERT INTO ACESSO (id_aluno, id_roleta, data_hora, tipo_movimento, autorizado) 
VALUES (1, 1, NOW(), 'ENTRADA', TRUE);

UPDATE ACESSO SET autorizado = FALSE WHERE id_acesso = 1;

DELETE FROM ACESSO WHERE id_acesso = 1;

SELECT * FROM ACESSO WHERE id_aluno = 1 ORDER BY data_hora DESC;

-- SERIE_MUSCULACAO
INSERT INTO SERIE_MUSCULACAO (id_aluno, id_instrutor, nome, data_inicio, id_administrador, data_validade) 
VALUES (1, 1, 'Treino A - Hipertrofia Superiores', '2026-12-01', 1, '2027-02-01');

UPDATE SERIE_MUSCULACAO SET data_validade = '2027-03-01' WHERE id_serie = 1;

DELETE FROM SERIE_MUSCULACAO WHERE id_serie = 1;

SELECT * FROM SERIE_MUSCULACAO WHERE id_aluno = 1 AND data_validade >= CURDATE();

-- SERIE_EXERCICIO
INSERT INTO SERIE_EXERCICIO (id_serie, id_exercicio, ordem, series, repeticoes, carga_kg) 
VALUES (1, 1, 1, 4, 12, 35.50);

UPDATE SERIE_EXERCICIO SET carga_kg = 40.00, repeticoes = 10 WHERE id_serie = 1 AND id_exercicio = 1;

DELETE FROM SERIE_EXERCICIO WHERE id_serie = 1 AND id_exercicio = 1;

SELECT * FROM SERIE_EXERCICIO WHERE id_serie = 1 ORDER BY ordem ASC;

-- MATRICULA
INSERT INTO MATRICULA (id_aluno, data_matricula, data_validade, status) 
VALUES (1, '2026-12-01', '2027-12-01', 'ATIVA');

UPDATE MATRICULA SET status = 'INADIMPLENTE' WHERE id_matricula = 1;

DELETE FROM MATRICULA WHERE id_matricula = 1;

SELECT * FROM MATRICULA WHERE id_aluno = 1;

-- PAGAMENTO
INSERT INTO PAGAMENTO (id_matricula, data_pagamento, valor, forma_pagamento, status) 
VALUES (1, NOW(), 149.90, 'CARTAO_CREDITO', 'PAGO');

UPDATE PAGAMENTO SET status = 'ESTORNADO' WHERE id_pagamento = 1;

DELETE FROM PAGAMENTO WHERE id_pagamento = 1;

SELECT * FROM PAGAMENTO WHERE id_matricula = 1;

-- AVALIACAO_FISICA
INSERT INTO AVALIACAO_FISICA (id_aluno, id_instrutor, data_hora_agendada, status, peso, altura, percentual_gordura) 
VALUES (1, 1, '2026-12-10 10:00:00', 'AGENDADA', NULL, NULL, NULL);

UPDATE AVALIACAO_FISICA 
SET status = 'CONCLUIDA', peso = 64.50, altura = 1.68, percentual_gordura = 21.40 
WHERE id_avaliacao = 1;

DELETE FROM AVALIACAO_FISICA WHERE id_avaliacao = 1;

SELECT * FROM AVALIACAO_FISICA WHERE id_aluno = 1;

-- SERVICO
INSERT INTO SERVICO (nome, id_categoria, descricao, valor_mensal, id_administrador, ativo) 
VALUES ('Musculação + Spinning', 1, 'Acesso livre à musculação e aulas de spinning', 149.90, 1, TRUE);

UPDATE SERVICO SET valor_mensal = 159.90 WHERE id_servico = 1;

DELETE FROM SERVICO WHERE id_servico = 1;

SELECT * FROM SERVICO WHERE ativo = TRUE;

-- MATRICULA_SERVICO
INSERT INTO MATRICULA_SERVICO (id_matricula, id_servico, valor_contratado) 
VALUES (1, 1, 149.90);

UPDATE MATRICULA_SERVICO SET valor_contratado = 139.90 WHERE id_matricula = 1 AND id_servico = 1;

DELETE FROM MATRICULA_SERVICO WHERE id_matricula = 1 AND id_servico = 1;

SELECT * FROM MATRICULA_SERVICO WHERE id_matricula = 1;

-- AULA
INSERT INTO AULA (id_servico, id_instrutor, id_area, data_hora, duracao_minutos, capacidade, status, id_administrador) 
VALUES (1, 1, 1, '2026-12-07 18:00:00', 45, 25, 'AGENDADA', 1);

UPDATE AULA SET status = 'CANCELADA' WHERE id_aula = 1;

DELETE FROM AULA WHERE id_aula = 1;

SELECT * FROM AULA WHERE data_hora >= NOW() AND status = 'AGENDADA';

-- INSCRICAO_AULA
INSERT INTO INSCRICAO_AULA (id_aula, id_aluno, data_inscricao) 
VALUES (1, 1, NOW());

UPDATE INSCRICAO_AULA SET data_inscricao = NOW() WHERE id_aula = 1 AND id_aluno = 1;

DELETE FROM INSCRICAO_AULA WHERE id_aula = 1 AND id_aluno = 1;

SELECT * FROM INSCRICAO_AULA WHERE id_aula = 1;