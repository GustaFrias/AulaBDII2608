DELIMITER //

CREATE PROCEDURE InserirDadosEscola(
    IN codigo_curso INT,
    IN nome_turma VARCHAR(255),
    IN nome_aluno VARCHAR(255),
    IN idade_aluno INT,
    IN nota_aluno DECIMAL(5,2)
)
BEGIN
    -- 1° PASSO: Inserir a turma (sempre insere uma nova)
    INSERT INTO turmas (turma, id_curso) VALUES (nome_turma, codigo_curso);
    
    -- 2° PASSO: Inserir o aluno (pega o ID da turma que acabou de criar)
    INSERT INTO alunos (nome, idade, id_turma) 
    VALUES (nome_aluno, idade_aluno, LAST_INSERT_ID());
    
    -- 3° PASSO: Inserir a nota no boletim
    INSERT INTO boletim (id_curso, id_turma, id_aluno, nota) 
    VALUES (codigo_curso, LAST_INSERT_ID()-1, LAST_INSERT_ID(), nota_aluno);
END //

DELIMITER ;
