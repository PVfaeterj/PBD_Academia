```mermaid
erDiagram
    ADMINISTRADOR ||--o{ EXERCICIO : gerencia
    ADMINISTRADOR ||--o{ ROLETA : configura
    ADMINISTRADOR ||--o{ ALUNO : altera
    ADMINISTRADOR ||--o{ INSTRUTOR : cadastra
    ADMINISTRADOR ||--o{ CATEGORIA_SERVICO : gerencia
    ADMINISTRADOR ||--o{ AREA : gerencia
    ADMINISTRADOR ||--o{ SERIE_MUSCULACAO : gerencia
    ADMINISTRADOR ||--o{ SERVICO : gerencia
    ADMINISTRADOR ||--o{ AULA : programa

    ROLETA ||--o{ ACESSO : controla
    ALUNO ||--o{ ACESSO : registra
    ALUNO ||--o{ SERIE_MUSCULACAO : recebe
    ALUNO ||--o{ MATRICULA : realiza
    ALUNO ||--o{ AVALIACAO_FISICA : agenda
    ALUNO ||--o{ INSCRICAO_AULA : "reserva vaga"

    INSTRUTOR ||--o{ SERIE_MUSCULACAO : elabora
    INSTRUTOR ||--o{ AVALIACAO_FISICA : realiza
    INSTRUTOR ||--o{ AULA : ministra

    SERIE_MUSCULACAO ||--|{ SERIE_EXERCICIO : "compoe-se de"
    EXERCICIO ||--o{ SERIE_EXERCICIO : "participa de"

    MATRICULA ||--o{ PAGAMENTO : "e paga por"
    MATRICULA ||--|{ MATRICULA_SERVICO : contem
    SERVICO ||--o{ MATRICULA_SERVICO : "e contratado em"

    CATEGORIA_SERVICO ||--o{ SERVICO : classifica
    SERVICO ||--o{ AULA : "e ofertado em"
    AREA ||--o{ AULA : sedia
    AULA ||--o{ INSCRICAO_AULA : recebe

    ADMINISTRADOR {
        int id_administrador PK
        string nome
        string cpf UK
        string email UK
        string senha_hash
        string perfil
        boolean ativo
    }

    EXERCICIO {
        int id_exercicio PK
        string nome
        string grupo_muscular
        int id_administrador FK
    }

    ROLETA {
        int id_roleta PK
        string localizacao
        int id_administrador FK
        string status
    }

    ALUNO {
        int id_aluno PK
        string nome
        string cpf UK
        date data_nascimento
        string email UK
        string telefone
        string senha_hash
    }

    INSTRUTOR {
        int id_instrutor PK
        string nome
        string cref UK
        int id_administrador FK
        string email UK
    }

    CATEGORIA_SERVICO {
        int id_categoria PK
        string nome
        string descricao
        boolean ativo
        int id_administrador FK
    }

    AREA {
        int id_area PK
        string nome
        int capacidade_maxima
        string status
        int id_administrador FK
    }

    ACESSO {
        int id_acesso PK
        int id_aluno FK
        int id_roleta FK
        datetime data_hora
        string tipo_movimento
        boolean autorizado
    }

    SERIE_MUSCULACAO {
        int id_serie PK
        int id_aluno FK
        int id_instrutor FK
        string nome
        date data_inicio
        int id_administrador FK
        date data_validade
    }

    SERIE_EXERCICIO {
        int id_serie PK, FK
        int id_exercicio PK, FK
        int ordem
        int series
        int repeticoes
        decimal carga_kg
    }

    MATRICULA {
        int id_matricula PK
        int id_aluno FK
        date data_matricula
        date data_validade
        string status
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_matricula FK
        datetime data_pagamento
        decimal valor
        string forma_pagamento
        string status
    }

    AVALIACAO_FISICA {
        int id_avaliacao PK
        int id_aluno FK
        int id_instrutor FK
        datetime data_hora_agendada
        string status
        decimal peso
        decimal altura
        decimal percentual_gordura
    }

    SERVICO {
        int id_servico PK
        string nome
        int id_categoria FK
        string descricao
        decimal valor_mensal
        int id_administrador FK
        boolean ativo
    }

    MATRICULA_SERVICO {
        int id_matricula PK, FK
        int id_servico PK, FK
        decimal valor_contratado
    }

    AULA {
        int id_aula PK
        int id_servico FK
        int id_instrutor FK
        int id_area FK
        datetime data_hora
        int duracao_minutos
        int capacidade
        string status
        int id_administrador FK
    }

    INSCRICAO_AULA {
        int id_aula PK, FK
        int id_aluno PK, FK
        datetime data_inscricao
    }
```
