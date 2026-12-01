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





      
