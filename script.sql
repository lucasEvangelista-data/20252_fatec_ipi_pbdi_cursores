DO $$
DECLARE
--cursor vinculado (bound)
cur_nomes_e_inscritos CURSOR FOR SELECT youtuber, subscribers FROM
tb_top_youtubers;
--capaz de abrigar uma tupla inteira
--tupla.youtuber nos dá o nome do youtuber
--tupla.subscribers nos dá o número de inscritos
tupla RECORD;
resultado TEXT DEFAULT '';
BEGIN
--Abertura do cursor
OPEN cur_nomes_e_inscritos;
FETCH cur_nomes_e_inscritos INTO tupla;
WHILE FOUND LOOP
resultado := resultado || tupla.youtuber || ':' || tupla.subscribers || ',';
FETCH cur_nomes_e_inscritos INTO tupla;
END LOOP;
CLOSE cur_nomes_e_inscritos;
RAISE NOTICE '%', resultado;
END;
$$


-- DO $$
-- DECLARE
-- --1. declaração do cursor
-- --esse cursor é unbound por não ser associado a nenhuma query
-- cur_nomes_youtubers REFCURSOR;
-- --para armazenar o nome do youtuber a cada iteração
-- v_youtuber VARCHAR(200);
-- BEGIN
-- --2. abertura do cursor
-- OPEN cur_nomes_youtubers FOR
-- SELECT youtuber
-- FROM
-- tb_top_youtubers;
-- LOOP
-- --3. Recuperação dos dados de interesse
-- FETCH cur_nomes_youtubers INTO v_youtuber;
-- --FOUND é uma variável especial que indica
-- EXIT WHEN NOT FOUND;
-- RAISE NOTICE '%', v_youtuber;
-- END LOOP;
-- --4. Fechamento do cursos
-- CLOSE cur_nomes_youtubers;
-- END;
-- $$