DO $$
--Declaração do cursor
DECLARE
cur_delete REFCURSOR;
tupla RECORD;
BEGIN
--abertura
-- scroll para poder voltar ao início
OPEN cur_delete SCROLL FOR SELECT * FROM tb_top_youtubers;
LOOP
--recuperação dados interesse
FETCH cur_delete INTO tupla;
EXIT WHEN NOT FOUND;
IF tupla.video_count IS NULL THEN
DELETE FROM tb_top_youtubers WHERE CURRENT OF cur_delete;
END IF;
END LOOP;
-- loop para exibir item a item, de baixo para cima
LOOP
FETCH BACKWARD FROM cur_delete INTO tupla;
EXIT WHEN NOT FOUND;
RAISE NOTICE '%', tupla;
END LOOP;
CLOSE cur_delete;
END;
$$





-- DO $$
-- DECLARE
--     v_ano INT:= 2010;
--     v_inscristos 
--     cur_ano_inscritos CURSOR(ano INT, inscritos INT)
--     FOR SELECT youtuber FROM tb_top_youtubers
--     WHERE started >= ano AND subscribers >= inscritos;
--     v_youtuber VARCHAR (200);
-- BEGIN
--     --passando argumentos pela ordem, de maneira posocional
--     -- OPEN cur_ano_inscritos(v_ano, v_inscritos);
--     -- --se preferir posso passar argumentos por nome
--     -- OPEN cur_ano_inscritos(ano := v_ano, inscritos := v_inscritos);
--     -- OPEN cur_ano_inscritos(inscritos := v_inscritos, ano := v_ano);
--     -- --errado:
--     -- OPEN cur_ano_inscritos(v_inscritos, v_ano);
--     OPEN cur_ano_inscritos(inscritos := v_inscritos, ano := v_ano);
--     LOOP
--         FETCH cur_ano_inscritos INTO v_youtuber;
--         EXIT WHEN NOT FOUND;
--         RAISE NOTICE '%', v_youtuber;
--         END LOOP;
-- CLOSE cur_ano_inscritos;
-- END;
-- $$
    
    





-- DO $$
-- DECLARE
-- --cursor vinculado (bound)
-- cur_nomes_e_inscritos CURSOR FOR SELECT youtuber, subscribers FROM
-- tb_top_youtubers;
-- --capaz de abrigar uma tupla inteira
-- --tupla.youtuber nos dá o nome do youtuber
-- --tupla.subscribers nos dá o número de inscritos
-- tupla RECORD;
-- resultado TEXT DEFAULT '';
-- BEGIN
-- --Abertura do cursor
-- OPEN cur_nomes_e_inscritos;
-- FETCH cur_nomes_e_inscritos INTO tupla;
-- WHILE FOUND LOOP
-- resultado := resultado || tupla.youtuber || ':' || tupla.subscribers || ',';
-- FETCH cur_nomes_e_inscritos INTO tupla;
-- END LOOP;
-- CLOSE cur_nomes_e_inscritos;
-- RAISE NOTICE '%', resultado;
-- END;
-- $$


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