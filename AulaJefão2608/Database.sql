CREATE DATABASE Escola;
USE Escola;

-- 1. Tabela de turmas (primeira)
CREATE TABLE turmas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    turma VARCHAR(255) NOT NULL,
    id_curso INT NOT NULL
);

-- 2. Tabela de alunos (depende de turmas)
CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    id_turma INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turmas(id)
);

-- 3. Tabela de boletim (depende de turmas e alunos)
CREATE TABLE boletim (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_curso INT NOT NULL,
    id_turma INT NOT NULL,
    id_aluno INT NOT NULL,
    nota DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turmas(id),
    FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno)
);

