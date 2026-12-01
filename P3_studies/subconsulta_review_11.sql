--Liste o nome, salário, e-mail e número do departamento dos professores
--que trabalham no departamento chamado Departamento de
--Computação

SELECT nome,salario,email,id_departamento
FROM professor
WHERE id_departamento = (select id FROM departamento
                          WHERE nome = 'Departamento de Computação');


--Liste o id, sigla, nome e número de créditos das disciplinas que possuem
--número de créditos maior do que as disciplinas de nome Física I e
--Geometria Analítica.


SELECT id,sigla,nome,creditos
FROM disciplina 
WHERE creditos > ALL (
  SELECT creditos
  FROM disciplina 
  WHERE nome IN('Física I','Geometria Analítica')
  );
  

--Liste o id, nome e data de nascimento dos alunos mais velhos que a Júlia
--Souza ou que o Vinícius Lima.

SELECT id,nome,data_nasc
FROM aluno
WHERE data_nasc < ANY (
  SELECT data_nasc 
  from alunos
  WHERE nome IN ('Júlia Souza','Vinícius Lima')


-- Liste o RA, nome, e-mail, id do curso e situação dos alunos que cursam os
--cursos chamados Ciência da Computação ou Licenciatura em Física.
--Ordene os resultados por curso.

SELECT ra, nome, email, id_curso, situacao FROM aluno
WHERE id_curso IN (
  SELECT id
  FROM curso
  WHERE nome IN('Ciência da Computação','Licenciatura em Física')
)
ORDER BY id_curso;

--Liste o id, nome e e-mail dos professores que não são responsáveis pelos
--departamentos chamados Departamento de Matemática ou
--Departamento de Física.

SELECT id,nome,email
FROM professor
WHERE id_departamento NOT IN (
  SELECT id 
  FROM departamento
  WHERE nome IN ('Departamento de Matemática','Departamento de Física')
  AND id IS NOT NULL
  );


--Liste o nome e e-mail dos professores que possuem dependentes.

SELECT nome,email FROM professor p
WHERE EXISTS (
  SELECT 1 FROM dependente d
  WHERE d.id_professor = p.id
  );

--Liste o nome, RA e id do curso dos alunos que não cursam o curso
--chamado Ciência da Computação. Ordene os resultados por curso.

SELECT nome,ra,id_curso FROM aluno a
WHERE NOT EXISTS (
  SELECT 1
  FROM curso c
  WHERE c.nome = 'Ciência da Computação'
  AND a.id_curso = c.id
);
ORDER BY id_curso;


  




  
  
