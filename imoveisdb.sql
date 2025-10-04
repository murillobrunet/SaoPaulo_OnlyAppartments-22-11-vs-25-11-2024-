SELECT * from apartamentos_comparacao
LIMIT 3


-- 🔹 1. Quantos imóveis subiram, caíram ou ficaram estáveis?
SELECT 
    CASE 
        WHEN diferenca_percent <= -0.10 THEN 'Caiu >10%'
        WHEN diferenca_percent < 0 THEN 'Caiu até 10%'
        WHEN diferenca_percent = 0 THEN 'Estável'
        WHEN diferenca_percent < 0.10 THEN 'Subiu até 10%'
        ELSE 'Subiu >10%'
    END AS faixa_variacao,
    COUNT(*) AS quantidade,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS percentual
FROM apartamentos_comparacao
GROUP BY faixa_variacao
ORDER BY quantidade DESC;

🔹 2. Diferença média por número de quartos
SELECT 
    bedrooms_25 AS quartos,
    ROUND(AVG(diferenca_preco), 2) AS media_diferenca_reais,
    ROUND(AVG(diferenca_percent) * 100, 2) AS media_diferenca_percentual
FROM apartamentos_comparacao
GROUP BY bedrooms_25
ORDER BY quartos;


🔹 3. Quais regiões tiveram maior valorização ou desvalorização?
SELECT 
    area_25,
    ROUND(AVG(diferenca_percent) * 100, 2) AS variacao_media_percentual,
    COUNT(*) AS quantidade_imoveis
FROM apartamentos_comparacao
GROUP BY area_25
HAVING COUNT(*) > 5
ORDER BY variacao_media_percentual DESC;


🔹 4. Ranking dos imóveis com maior variação positiva e negativa
-- Top 10 que mais subiram
SELECT id, adress, price_22, price_25, diferenca_preco, ROUND(diferenca_percent*100,2) AS dif_percent
FROM apartamentos_comparacao
ORDER BY diferenca_percent DESC
LIMIT 10;

-- Top 10 que mais caíram
SELECT id, adress, price_22, price_25, diferenca_preco, ROUND(diferenca_percent*100,2) AS dif_percent
FROM apartamentos_comparacao
ORDER BY diferenca_percent ASC
LIMIT 10;


🔹 5. Evolução do status below_price

-- Quer saber quantos imóveis saíram ou entraram na categoria "abaixo do preço".

SELECT 
    below_price_22 AS status_22,
    below_price_25 AS status_25,
    COUNT(*) AS quantidade
FROM apartamentos_comparacao
GROUP BY below_price_22, below_price_25
ORDER BY quantidade DESC;


🔹 6. Identificar imóveis estáveis

SELECT COUNT(*) AS estaveis
FROM apartamentos_comparacao
WHERE diferenca_preco = 0;

🔹 7.Classificação de imóveis por faixa de preço
SELECT adress,
    CASE 
        WHEN price_22 < 500000 THEN 'Econômico'
        WHEN price_22 < 1500000 THEN 'Médio'
        ELSE 'Alto Padrão'
    END AS faixa_preco
FROM apartamentos_comparacao;


🔹 8.Segmentação do mercado imobiliário
--Conta quantos imóveis há em cada categoria (COUNT(*)).
--Calcula a participação percentual (percentual).
SELECT 
    CASE 
        WHEN price_22 < 500000 THEN 'Econômico'
        WHEN price_22 < 1500000 THEN 'Médio'
        ELSE 'Alto Padrão'
    END AS faixa_preco,
    COUNT(*) AS quantidade,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS percentual
FROM apartamentos_comparacao
GROUP BY faixa_preco
ORDER BY quantidade DESC;
