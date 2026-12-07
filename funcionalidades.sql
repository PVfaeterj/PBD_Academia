USE academia_db;

-- 1. Validacao e registro de acesso na catraca
SELECT 
    a.id_aluno,
    a.nome AS aluno,
    m.id_matricula,
    m.status AS status_matricula,
    m.data_validade,
    CASE 
        WHEN m.status = 'ATIVA' AND m.data_validade >= CURDATE() THEN TRUE
        ELSE FALSE
    END AS acesso_liberado
FROM ALUNO a
LEFT JOIN MATRICULA m ON a.id_aluno = m.id_aluno
WHERE a.id_aluno = 1
ORDER BY m.data_validade DESC
LIMIT 1;

INSERT INTO ACESSO (id_aluno, id_roleta, data_hora, tipo_movimento, autorizado)
SELECT 
    a.id_aluno,
    1,
    NOW(),
    'ENTRADA',
    IF(m.status = 'ATIVA' AND m.data_validade >= CURDATE(), TRUE, FALSE)
FROM ALUNO a
LEFT JOIN MATRICULA m 
    ON a.id_aluno = m.id_aluno 
    AND m.status = 'ATIVA'
WHERE a.id_aluno = 1
LIMIT 1;

-- Historico de passagens na catraca
SELECT 
    ac.id_acesso,
    ac.data_hora,
    al.nome AS aluno,
    r.localizacao AS roleta,
    ac.tipo_movimento,
    CASE WHEN ac.autorizado = TRUE THEN 'LIBERADO' ELSE 'BLOQUEADO' END AS situacao
FROM ACESSO ac
INNER JOIN ALUNO al ON ac.id_aluno = al.id_aluno
INNER JOIN ROLETA r ON ac.id_roleta = r.id_roleta
ORDER BY ac.data_hora DESC;


-- Fechamento de matricula, servico e pagamento
START TRANSACTION;

INSERT INTO MATRICULA (id_aluno, data_matricula, data_validade, status)
VALUES (1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 YEAR), 'ATIVA');

SET @id_nova_matricula = LAST_INSERT_ID();

INSERT INTO MATRICULA_SERVICO (id_matricula, id_servico, valor_contratado)
SELECT @id_nova_matricula, id_servico, valor_mensal
FROM SERVICO
WHERE id_servico = 1;

INSERT INTO PAGAMENTO (id_matricula, data_pagamento, valor, forma_pagamento, status)
VALUES (@id_nova_matricula, NOW(), 149.90, 'PIX', 'PAGO');

COMMIT;


-- Consulta da ficha de treino do aluno
SELECT 
    al.nome AS aluno,
    sm.nome AS ficha_treino,
    sm.data_inicio,
    sm.data_validade,
    inst.nome AS instrutor_responsavel,
    se.ordem,
    ex.grupo_muscular,
    ex.nome AS exercicio,
    se.series,
    se.repeticoes,
    se.carga_kg
FROM SERIE_MUSCULACAO sm
INNER JOIN ALUNO al ON sm.id_aluno = al.id_aluno
INNER JOIN INSTRUTOR inst ON sm.id_instrutor = inst.id_instrutor
INNER JOIN SERIE_EXERCICIO se ON sm.id_serie = se.id_serie
INNER JOIN EXERCICIO ex ON se.id_exercicio = ex.id_exercicio
WHERE al.id_aluno = 1 
  AND sm.data_validade >= CURDATE()
ORDER BY sm.id_serie, se.ordem ASC;


-- Vagas disponiveis e inscricao em aula
SELECT 
    au.id_aula,
    sv.nome AS modalidade,
    ar.nome AS sala,
    inst.nome AS professor,
    au.data_hora,
    au.capacidade,
    COUNT(ia.id_aluno) AS total_inscritos,
    (au.capacidade - COUNT(ia.id_aluno)) AS vagas_restantes
FROM AULA au
INNER JOIN SERVICO sv ON au.id_servico = sv.id_servico
INNER JOIN AREA ar ON au.id_area = ar.id_area
INNER JOIN INSTRUTOR inst ON au.id_instrutor = inst.id_instrutor
LEFT JOIN INSCRICAO_AULA ia ON au.id_aula = ia.id_aula
WHERE au.status = 'AGENDADA' 
  AND au.data_hora > NOW()
GROUP BY au.id_aula, sv.nome, ar.nome, inst.nome, au.data_hora, au.capacidade
HAVING vagas_restantes > 0;

INSERT INTO INSCRICAO_AULA (id_aula, id_aluno, data_inscricao)
SELECT 1, 1, NOW()
FROM AULA au
LEFT JOIN INSCRICAO_AULA ia ON au.id_aula = ia.id_aula
WHERE au.id_aula = 1 
  AND au.status = 'AGENDADA'
GROUP BY au.id_aula, au.capacidade
HAVING COUNT(ia.id_aluno) < au.capacidade;