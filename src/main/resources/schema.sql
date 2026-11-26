PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS perfil (
                                      id   INTEGER PRIMARY KEY AUTOINCREMENT,
                                      nome TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS area (
                                    id   INTEGER PRIMARY KEY AUTOINCREMENT,
                                    nome TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS permissao (
                                         perfil_id INTEGER NOT NULL,
                                         area_id   INTEGER NOT NULL,
                                         PRIMARY KEY (perfil_id, area_id),
    FOREIGN KEY (perfil_id) REFERENCES perfil(id),
    FOREIGN KEY (area_id)   REFERENCES area(id)
    );

CREATE TABLE IF NOT EXISTS usuario (
                                       id                 INTEGER PRIMARY KEY AUTOINCREMENT,
                                       login              TEXT NOT NULL UNIQUE,
                                       senha_hash         TEXT NOT NULL,
                                       senha_salt         TEXT NOT NULL,
                                       perfil_id          INTEGER NOT NULL,
                                       cpf_cript          TEXT NOT NULL,
                                       email_cript        TEXT NOT NULL,
                                       telefone_cript     TEXT,
                                       tentativas_falhas  INTEGER NOT NULL DEFAULT 0,
                                       bloqueado_ate      TEXT,
                                       validade_visitante TEXT,
                                       FOREIGN KEY (perfil_id) REFERENCES perfil(id)
    );

CREATE TABLE IF NOT EXISTS token_recuperacao (
                                                 id         INTEGER PRIMARY KEY AUTOINCREMENT,
                                                 usuario_id INTEGER NOT NULL,
                                                 token_hash TEXT NOT NULL,
                                                 expira_em  TEXT NOT NULL,
                                                 usado      INTEGER NOT NULL DEFAULT 0,
                                                 FOREIGN KEY (usuario_id) REFERENCES usuario(id)
    );

CREATE TABLE IF NOT EXISTS log_acesso (
                                          id         INTEGER PRIMARY KEY AUTOINCREMENT,
                                          data_hora  TEXT NOT NULL,
                                          usuario_id INTEGER,
                                          area_id    INTEGER,
                                          tipo       TEXT NOT NULL,      -- ENTRADA ou SAIDA
                                          resultado  TEXT NOT NULL,      -- PERMITIDO ou NEGADO
                                          FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (area_id)    REFERENCES area(id)
    );

INSERT OR IGNORE INTO perfil (nome) VALUES ('Administrador'), ('Técnico'), ('Visitante');
INSERT OR IGNORE INTO area (nome) VALUES ('Sala de Servidores'), ('Sala de Rede'), ('Sala de Energia');