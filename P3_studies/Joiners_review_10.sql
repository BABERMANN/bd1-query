--Liste o id, nome e descrição dos cursos, bem como o id e nome dos
--departamentos a que pertencem.

SELECT c.id AS curso_id, c.nome AS curso_nome, c.descricao AS curso_descricao,
       d.id AS id_departamento, d.nome AS nome_departamento
FROM curso c INNER JOIN departamento d
ON c.id_departamento = id.d;


--Liste o id e nome dos departamentos, bem como a sigla, nome e número de
--créditos das disciplinas que oferecem. Considere apenas o Departamento
--de Computação e o Departamento de Matemática na listagem. Ordene os
--resultados por nome de departamento e, em seguida, por sigla do curso.


SELECT d.id AS id_departamento, d.nome AS nome_departamento,
       p.sigla AS sigla, p.nome AS nome_disciplina, p.creditos AS creditos_disciplina
FROM disciplina p INNER JOIN departamento d 
ON p.id_departamento = d.id 
WHERE d.nome IN ('Departamento de Computação','Departamento de Matemática')
ORDER BY d.nome, p.sigla;

--Liste o nome dos professores e o nome, data de nascimento e grau de
--parentesco de seus dependentes. Ordene os resultados por nome de
--professor e, em seguida, por data de nascimento do dependente
--decrescentemente.

SELECT p.nome AS nome_professor,
      d.nome AS dependente_nome, d.data_nasc AS dependente_data_nasc, d.grau_parentesco AS grau_dependente
FROM professor p INNER JOIN dependente d
ON d.id_professor = p.id
ORDER BY p.nome, d.data_nasc DESC;

--Liste o nome dos professores e o nome, data de nascimento e grau de
--parentesco de seus dependentes. Ordene os resultados por nome de
--professor e, em seguida, por nome do dependente. Inclua na listagem todos
--os professores, mesmo os que não possuem dependentes.

SELECT p.nome AS nome_professor
       d.nome AS dependente_nome, d.data_nasc AS dependente_data_nasc, d.grau_parentesco AS grau_dependente
FROM professor p LEFT JOIN dependente d
ON d.id_professor = p.id
ORDER BY p.nome,d.nome

--Liste o id, ano e semestre das turmas, bem como o nome do professor que a
--ministrou, além da sigla e do nome da disciplina oferecida na turma.

SELECT t.id AS turma_id, t.ano AS turma_ano, t.semestre AS semestre_turma
       p.nome AS nome_professor,
       d.sigla AS sigla_disciplina, d.nome AS nome_disciplina
FROM turma t INNER JOIN professor p ON t.id_professor = p.id INNER JOIN disciplina p ON t.id_disciplina = d.id

--Liste o id, a sigla e o nome das disciplinas, além da sigla e nome das
--disciplinas que são seus pré-requisitos. Ordene os resultados por nome da
--disciplina e, em seguida, por nome da disciplina que é pré-requisito.

SELECT d.id    AS id_disciplina,
       d.sigla AS sigla,
       d.nome  AS nome_disciplina,
       pr.sigla AS sigla_prereq,
       pr.nome  AS nome_prereq
FROM disciplina d
INNER JOIN disciplina_prerequisito dp ON dp.id_disciplina = d.id
INNER JOIN disciplina pr              ON dp.id_prerequisito = pr.id
ORDER BY d.nome, pr.nome;

--Liste a sigla e nome da disciplina Banco de Dados I, o RA, nome e situação
--dos alunos que a cursaram, bem como o id da turma, ano e semestre em que
--cursaram a disciplina, além de suas médias e frequências. Ordene os
--resultados por média obtida, de forma decrescente.

SELECT d.sigla AS sigla_disciplina, d.nome AS disciplina_nome,
       a.ra AS ra_aluno, a.nome AS aluno_nome, a.situacao AS aluno situacao, m.media AS media_aluno, m.frequencia AS aluno_frequencia
       t.id AS id_turma, t.ano AS turma_ano, t.semestre AS turma_semestre
FROM disciplina d
WHERE d.nome = 'Banco de Dados I'
INNER JOIN turma t ON t.id_disciplina = d.id
INNER JOIN matriculado m ON m.id_turma = t.id
INNER JOIN aluno a ON m.id_aluno = a.id
ORDER BY m.media DESC;

--Para as disciplinas pertencentes ao curso Licenciatura em Matemática, liste a
--sigla e o nome da disciplina, o nome do departamento a que pertence a
--disciplina, o id, ano e semestre das turmas oferecidas, o nome do professor
--que a ministrou, o RA e nome dos alunos que as cursaram, além da média e
--frequência obtidas por eles. Deixe na listagem somente os alunos que
--obtiveram média >= 6,0 e frequência >= 75,0. Ordene os resultados por
--sigla da disciplina e, em seguida, por nome do aluno.

SELECT d.sigla AS sigla_disciplina, d.nome AS nome_disciplina,
       de.nome AS nome_departamento,
       t.id AS turma_id, t.ano AS turma_ano, t.semestre AS turma_semestre,
       p.nome AS nome_professor, 
       a.ra AS alunos, a.nome AS nome_alunos,
       m.media AS media_alunos, m.frequencia AS frequencia_aluno
FROM disciplina d
INNER JOIN departamento de ON d.id_departamento = de.id
INNER JOIN turma t ON t.id_disciplina = d.id
INNER JOIN professor p ON t.id_prof = p.id
INNER JOIN matricula m ON m.id_turma = t.id
INNER JOIN aluno a ON m.id_aluno = a.id
INNER JOIN curso c ON a.id_curso = c.id
WHERE m.media >= 6 
  AND m.frequencia >= 75.0
  AND c.nome = 'Licenciatura em Matemática'
ORDER BY d.sigla, a.nome;

--Liste o nome do curso e a quantidade de alunos de cada curso.       

SELECT c.nome AS nome_curso, COUNT(a.id) AS quantidade_alunos
FROM curso c
LEFT JOIN alunos a ON = a.id_curso = c.id
GROUP BY c.id, c.nome

--Liste o nome do departamento e a soma salarial dos professores de cada
--departamento. Deixe na listagem somente os departamentos cuja soma
--salarial ultrapasse 28.600,00.

SELECT d.nome AS nome_departamento, SUM(p.salario) AS soma_salario
FROM departamento d
INNER JOIN professor p ON p.id_departamento = d.id
GROUP BY d.id, d.nome
HAVING SUM(p.salario) > 28600,00






      
