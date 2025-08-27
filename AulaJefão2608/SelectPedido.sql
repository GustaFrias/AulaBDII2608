-- Consulta específica: turma 3ds do curso técnico em desenvolvimento de sistemas
SELECT 
    CASE 
        WHEN b.id_curso = 1 THEN 'técnico em desenvolvimento de sistemas'
        WHEN b.id_curso = 2 THEN 'técnico em informática'
        ELSE 'outro curso'
    END AS curso,
    t.turma,
    a.nome,
    b.nota
FROM boletim b
JOIN alunos a ON a.id_aluno = b.id_aluno
JOIN turmas t ON t.id = b.id_turma
WHERE t.turma = '3ds' AND b.id_curso = 1
ORDER BY a.nome;
