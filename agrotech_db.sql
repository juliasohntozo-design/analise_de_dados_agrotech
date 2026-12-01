-- =====================================================================
-- PROJETO: AGROTECH SOLUTIONS - GESTÃO DE ESTOQUE
-- BANCO DE DADOS: agropecuaria_db
-- =====================================================================

-- =====================================================================
-- 1. CONFIGURAÇÃO INICIAL (BANCO, TABELA E CARGA DE DADOS)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS agropecuaria_db;
USE agropecuaria_db;

-- Criação da tabela tb_vendas_agro
CREATE TABLE IF NOT EXISTS tb_vendas_agro (
    id INT PRIMARY KEY,
    produto VARCHAR(100),
    categoria VARCHAR(50),
    fornecedor VARCHAR(100),
    estado VARCHAR(50),
    quantidade INT,
    valor_unitario DECIMAL(10,2),
    data_venda DATE,
    estoque BOOLEAN
);

-- Inserção dos registros iniciais e dados com inconsistências
INSERT INTO tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),
-- Registros com problemas para limpeza
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);


-- =====================================================================
-- 2. PARTE 1 — LIMPEZA E TRATAMENTO DE DADOS
-- =====================================================================

-- 01. Remoção de registros duplicados
DELETE FROM tb_vendas_agro WHERE id = 51;
DELETE FROM tb_vendas_agro WHERE id = 52;
DELETE FROM tb_vendas_agro WHERE id = 53;

-- 02. Padronização dos nomes dos produtos
UPDATE tb_vendas_agro SET produto = "Milho Safrinha" WHERE id = 54;
UPDATE tb_vendas_agro SET produto = "Soja Premium" WHERE id = 55;
UPDATE tb_vendas_agro SET produto = "Ração Bovina 25kg" WHERE id = 56;
UPDATE tb_vendas_agro SET produto = "Fertilizante NPK" WHERE id = 57;
UPDATE tb_vendas_agro SET produto = "Inseticida Power" WHERE id = 58;

-- 03. Padronização dos fornecedores
UPDATE tb_vendas_agro SET fornecedor = "Campo Verde" WHERE id = 59;
UPDATE tb_vendas_agro SET fornecedor = "NutriCampo" WHERE id = 60;
UPDATE tb_vendas_agro SET fornecedor = "BioPlant" WHERE id = 61;

-- 04. Correção dos valores unitários
UPDATE tb_vendas_agro SET valor_unitario = 160.00 WHERE id = 62;
UPDATE tb_vendas_agro SET valor_unitario = 950.00 WHERE id = 63;
UPDATE tb_vendas_agro SET valor_unitario = 55.50 WHERE id = 64;
UPDATE tb_vendas_agro SET valor_unitario = 275.00 WHERE id = 65;

-- 05. Correção das quantidades
UPDATE tb_vendas_agro SET quantidade = 170 WHERE id = 66;
UPDATE tb_vendas_agro SET quantidade = 66 WHERE id = 67;

-- 06. Padronização dos estados
UPDATE tb_vendas_agro SET estado = "PR" WHERE id = 68;
UPDATE tb_vendas_agro SET estado = "SP" WHERE id = 69;

-- 07. Padronização das categorias
UPDATE tb_vendas_agro SET categoria = "Grãos" WHERE id = 70;
UPDATE tb_vendas_agro SET categoria = "Rações" WHERE id = 71;

-- 08. Exclusão de datas incompatíveis
DELETE FROM tb_vendas_agro WHERE data_venda > '2025-12-31';

-- 09. Exclusão de registros de teste
DELETE FROM tb_vendas_agro
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');

-- 10. Bloqueio comercial de defensivos
UPDATE tb_vendas_agro
SET estoque = false
WHERE categoria = 'Defensivos' AND valor_unitario > 800.00;


-- =====================================================================
-- 3. PARTE 2 — RELATÓRIO GERENCIAL DA AGROTECH SOLUTIONS
-- =====================================================================

-- Produtos disponíveis (estoque = TRUE)
SELECT COUNT(*) AS total_registros_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- Participação dos fornecedores (quantidade de registros)
SELECT fornecedor, COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;

-- 10 registros de maior valor unitário
SELECT produto, categoria, valor_unitario, estado
FROM tb_vendas_agro
ORDER BY valor_unitario DESC
LIMIT 10;

-- Valor unitário médio por categoria
SELECT categoria, ROUND(AVG(valor_unitario)) AS valor_unitario_medio
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY categoria;

-- Sementes e Grãos disponíveis em estoque
SELECT produto, categoria, quantidade, valor_unitario, estado
FROM tb_vendas_agro
WHERE categoria IN ('Sementes', 'Grãos')
  AND estoque = TRUE
ORDER BY categoria, produto;

-- Registros com quantidade superior a 200 unidades
SELECT produto, quantidade, estado
FROM tb_vendas_agro
WHERE quantidade > 200
ORDER BY quantidade DESC;

-- Valor potencial do estoque disponível
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_estoque_disponivel
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- Produtos indisponíveis por categoria (estoque = FALSE)
SELECT categoria, COUNT(*) AS registros_indisponiveis
FROM tb_vendas_agro
WHERE estoque = FALSE
GROUP BY categoria
HAVING COUNT(*) >= 1
ORDER BY registros_indisponiveis DESC, categoria;

-- Registros entre 01/03/2025 e 31/05/2025 (inclusive)
SELECT produto, categoria, data_venda, valor_unitario, estado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda ASC, produto;


-- =====================================================================
-- 4. KPIS DE ESTOQUE (AGROTECH) - TOTAL: 10 KPIS
-- =====================================================================

-- KPI 01: Produtos disponíveis
SELECT COUNT(*) AS produtos_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 02: Produtos indisponíveis
SELECT COUNT(*) AS produtos_indisponiveis
FROM tb_vendas_agro
WHERE estoque = FALSE;

-- KPI 03: Percentual de disponibilidade
SELECT
    ROUND(
        COUNT(CASE WHEN estoque = TRUE THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS percentual_disponivel
FROM tb_vendas_agro;

-- KPI 04: Quantidade de unidades disponíveis
SELECT SUM(quantidade) AS total_unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 05: Valor potencial do estoque disponível
SELECT
    ROUND(
        SUM(quantidade * valor_unitario),
        2
    ) AS valor_estoque_disponivel
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 06: Valor do estoque por fornecedor
SELECT
    fornecedor,
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_disponivel,
    ROUND(
        SUM(quantidade * valor_unitario) * 100.0 /
        (SELECT SUM(quantidade * valor_unitario)
         FROM tb_vendas_agro
         WHERE estoque = TRUE),
        2
    ) AS percentual_do_estoque
FROM tb_vendas_agro
WHERE estoque = TRUE
GROUP BY fornecedor
ORDER BY valor_disponivel DESC;

-- KPI 07: Produtos acima do preço médio geral
SELECT
    fornecedor,
    categoria,
    valor_unitario
FROM tb_vendas_agro
WHERE valor_unitario > (
    SELECT AVG(valor_unitario)
    FROM tb_vendas_agro
)
ORDER BY valor_unitario DESC;

-- KPI 08: Categoria mais registrada (Ajustado com LIMIT)
SELECT
    categoria,
    COUNT(*) AS total_registros
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY total_registros DESC
LIMIT 1;

-- KPI 09: Quantidade de unidades por estado
SELECT
    estado,
    SUM(quantidade) AS unidades_disponiveis,
    ROUND(
        SUM(quantidade) * 100.0 /
        (SELECT SUM(quantidade)
         FROM tb_vendas_agro
         WHERE estoque = TRUE),
        2
    ) AS percentual_do_total
FROM tb_vendas_agro
WHERE estoque = TRUE
GROUP BY estado
ORDER BY unidades_disponiveis DESC;

-- KPI 10: Valor potencial dos produtos indisponíveis
SELECT
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_indisponivel,
    (SELECT ROUND(SUM(quantidade * valor_unitario), 2)
     FROM tb_vendas_agro
     WHERE estoque = TRUE
    ) AS valor_disponivel
FROM tb_vendas_agro
WHERE estoque = FALSE;