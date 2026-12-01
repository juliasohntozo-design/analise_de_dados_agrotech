# Análise de Dados e Indicadores Gerenciais — AgroTech Solutions

Repositório oficial do projeto de auditoria de dados, relatórios gerenciais e criação de Indicadores-Chave de Desempenho (KPIs) para a **AgroTech Solutions**.

---

## 1. Visão Geral

A **AgroTech Solutions** atua na comercialização de insumos e produtos agrícolas e iniciou a consolidação dos registros de suas filiais regionais em uma base única (`tb_vendas_agro`). Durante a integração, foram identificadas inconsistências críticas — como registros duplicados, erros ortográficos, preços negativos ou irreais, quantidades inválidas, datas futuras e registros de teste.

O objetivo deste projeto foi executar um processo completo de **auditoria e saneamento de dados**, extrair **consultas gerenciais** e estruturar **10 KPIs estratégicos** para apoiar as decisões comerciais, financeiras e logísticas da diretoria.

### Estrutura do Projeto
* **Parte 1 — Limpeza e Tratamento de Dados:** Saneamento de 75 registros brutos para 68 registros íntegros e padronizados.
* **Parte 2 — Relatório Gerencial:** 10 consultas analíticas sobre disponibilidade, fornecedores, categorias, estados e períodos de venda.
* **Parte 3 — Catálogo de 10 KPIs:** Indicadores de disponibilidade, volume físico, potencial financeiro, concentração por fornecedor e distribuição geográfica.

### Integrantes do Grupo
* `[Nome do Integrante 1]`
* `[Nome do Integrante 2]`
* `[Nome do Integrante 3]`
* `[Nome do Integrante 4]`

---

## 2. Como Executar

### Pré-requisitos
* **MySQL Server 8.0+** (ou MariaDB equivalente)
* Cliente SQL de sua preferência (**MySQL Workbench**, **DBeaver**, **VS Code** ou terminal CLI)

### Passo a Passo de Execução
1. Clone este repositório ou baixe o arquivo SQL único (`AgroTech_Integrantes.sql`) localizado na raiz do projeto.
2. Abra o arquivo `.sql` no seu cliente MySQL em um ambiente onde o banco `agropecuaria_db` ainda não exista.
3. Execute o script completo sequencialmente (do início ao fim). O código executará automaticamente:
   * Criação do banco de dados `agropecuaria_db` e da tabela `tb_vendas_agro`;
   * Carga inicial dos 75 registros brutos (`INSERT`);
   * Aplicação das 10 etapas de limpeza e tratamento (`DELETE` e `UPDATE`);
   * Execução das 10 consultas do Relatório Gerencial;
   * Execução dos 10 KPIs de estoque.

---

## 3. Dicionário de Dados

### Tabela: `tb_vendas_agro`
* **Finalidade:** Armazenar o cadastro consolidado de produtos agrícolas, preços unitários, volumes armazenados, localização estadual e status de disponibilidade comercial das filiais da AgroTech Solutions.
* **Granularidade:** Cada linha representa um registro de produto comercializado/armazenado por uma filial em uma determinada data.

| Coluna | Tipo de Dado | Descrição | Restrições e Regras Aplicáveis | Exemplo (Base Tratada) |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT` | Identificador único do registro na base. | `PRIMARY KEY`, não nulo, único. | `1` |
| `produto` | `VARCHAR(100)` | Nome comercial do produto agrícola. | Padronizado conforme catálogo oficial (sem erros ortográficos ou registros de teste). | `'Milho Safrinha'` |
| `categoria` | `VARCHAR(50)` | Segmento comercial ao qual o produto pertence. | Valores padronizados: `Grãos`, `Rações`, `Fertilizantes`, `Defensivos`, `Minerais`, `Sementes`. | `'Grãos'` |
| `fornecedor` | `VARCHAR(100)` | Empresa fornecedora do produto. | Nomes oficiais padronizados (`AgroSul`, `Campo Verde`, `NutriCampo`, `AgroMax`, `BioPlant`, `Solo Forte`). | `'AgroSul'` |
| `estado` | `VARCHAR(50)` | Sigla da Unidade Federativa (UF) de registro/estoque. | Sigla padronizada em 2 letras maiúsculas (`PR`, `MT`, `SC`, `GO`, `MS`, `RS`, `SP`, `MG`). | `'PR'` |
| `quantidade` | `INT` | Volume físico de unidades armazenadas no registro. | Deve ser estritamente positivo (`> 0`). Representa **unidades físicas**, não contagem de registros. | `120` |
| `valor_unitario` | `DECIMAL(10,2)` | Preço comercial unitário do produto em Reais (R$). | Deve ser positivo e coerente com o padrão comercial da categoria. | `89.90` |
| `data_venda` | `DATE` | Data de registro/operação comercial do item. | Formato `YYYY-MM-DD`. Limite operacional válido até `2025-12-31`. | `'2025-01-10'` |
| `estoque` | `BOOLEAN` | Indica se o produto está disponível para venda. | `TRUE` (`1`) = disponível para comercialização; `FALSE` (`0`) = indisponível ou bloqueado. | `TRUE` |

#### Regras de Interpretação das Colunas Principais
* **`quantidade` vs. Contagem de Registros:** A coluna `quantidade` indica o volume físico de itens em estoque (ex.: 120 unidades), enquanto `COUNT(*)` contabiliza a quantidade de linhas/registros cadastrados na tabela.
* **`estoque`:** Define a aptidão comercial do registro. Produtos com `estoque = FALSE` incluem tanto itens sem disponibilidade imediata quanto defensivos de alto valor (`> R$ 800,00`) bloqueados estrategicamente pela diretoria.
* **`data_venda`:** Representa a data operacional do lançamento na base consolidada, restrita ao exercício de 2025.

---

## 4. Resultados do Tratamento e do Relatório Gerencial

### Resumo da Auditoria e Limpeza (Parte 1)
A base inicial contava com **75 registros**. Após a execução das 10 regras de saneamento, **7 registros inválidos foram removidos** (3 duplicidades de IDs 51, 52 e 53; 2 registros com datas futuras em 2028 e 2035; e 2 registros de teste com datas em 2040 e 2099), resultando em **68 registros válidos**:
* **Padronização Textual:** Correção de 5 nomes de produtos, 3 nomes de fornecedores, 2 siglas de estados (`PARANA` $\rightarrow$ `PR`, `SÃO PAULO` $\rightarrow$ `SP`) e 2 categorias sem acentuação (`Graos` $\rightarrow$ `Grãos`, `Racao` $\rightarrow$ `Rações`).
* **Correção Numérica:** Ajuste de 4 valores unitários inconsistentes (negativo, zerado, subfaturado e superfaturado) e 2 quantidades inválidas (`-10` e `0`).
* **Bloqueio Estratégico:** Atualização de `estoque = FALSE` para os defensivos com valor unitário superior a R$ 800,00 (4 registros afetados).

### Principais Resultados do Relatório Gerencial (Parte 2)
* **Disponibilidade Geral:** Dos 68 registros válidos, **48 registros (70,59%)** estão disponíveis para comercialização e **20 registros (29,41%)** estão indisponíveis.
* **Concentração por Fornecedor (Registros):** **Campo Verde** lidera com **16 registros** (23,53%), seguida por **NutriCampo** com **14 registros** (20,59%) e **AgroSul** com **11 registros** (16,18%).
* **Distribuição Geográfica (Registros):** **Paraná (PR)** e **Mato Grosso (MT)** concentram o maior número de cadastros, com **13 registros** cada (19,12% cada estado).
* **Valor Unitário Médio por Categoria:** **Defensivos** apresenta o maior ticket médio (**R$ 739,91**), seguido por **Fertilizantes** (**R$ 296,74**) e **Grãos** (**R$ 136,02**).
* **Valor Potencial do Estoque Disponível:** O somatório de `quantidade * valor_unitario` dos 48 itens ativos totaliza **R$ 769.784,00**.

---

## 5. Catálogo e Resultados dos 10 KPIs

> **Nota Importante:** Nos indicadores financeiros abaixo, o produto `quantidade × valor_unitario` representa o **valor potencial do estoque**, não devendo ser interpretado como faturamento ou lucro realizado.

### KPI 01 — Produtos disponíveis
* **Objetivo:** Mensurar a quantidade total de registros de produtos aptos para venda imediata.
* **Tabela e Colunas:** `tb_vendas_agro` (`estoque`)
* **Regra de Cálculo:** Contagem simples (`COUNT(*)`) de registros ativos.
* **Filtros:** `estoque = TRUE` (considera apenas registros disponíveis).
* **Unidade de Medida:** Registros.
* **Resultado Obtido:** **48 registros**.
* **Interpretação Gerencial:** Indica que 48 linhas do portfólio auditado estão liberadas para negociação imediata pela equipe comercial.

### KPI 02 — Produtos indisponíveis
* **Objetivo:** Monitorar o volume de registros bloqueados ou sem disponibilidade comercial.
* **Tabela e Colunas:** `tb_vendas_agro` (`estoque`)
* **Regra de Cálculo:** Contagem simples (`COUNT(*)`) de registros inativos.
* **Filtros:** `estoque = FALSE` (considera apenas registros indisponíveis).
* **Unidade de Medida:** Registros.
* **Resultado Obtido:** **20 registros**.
* **Interpretação Gerencial:** Representa o passivo de oferta do catálogo, exigindo triagem entre itens aguardando reposição e defensivos sob bloqueio estratégico da diretoria.

### KPI 03 — Percentual de disponibilidade
* **Objetivo:** Avaliar a taxa de disponibilidade geral do portfólio cadastrado.
* **Tabela e Colunas:** `tb_vendas_agro` (`estoque`)
* **Regra de Cálculo:** `(Numerador / Denominador) * 100`, arredondado em 2 casas decimais.
  * *Numerador:* `COUNT(CASE WHEN estoque = TRUE THEN 1 END)` (48 registros).
  * *Denominador:* `COUNT(*)` (68 registros totais).
  * *Tratamento de divisão por zero:* Como a base tratada possui 68 registros garantidos após a auditoria (`COUNT(*) > 0`), o denominador é estritamente positivo (em ambientes dinâmicos, recomenda-se `NULLIF(COUNT(*), 0)`).
* **Filtros:** Nenhum filtro `WHERE` (considera todos os 68 registros da base).
* **Unidade de Medida:** Percentual (`%`).
* **Resultado Obtido:** **70,59%**.
* **Interpretação Gerencial:** Aproximadamente 7 em cada 10 produtos cadastrados estão disponíveis. Quase 30% do catálogo encontra-se indisponível, sinalizando oportunidade de recuperação de oferta.

### KPI 04 — Quantidade de unidades disponíveis
* **Objetivo:** Medir a capacidade física total de atendimento da operação em volume de itens.
* **Tabela e Colunas:** `tb_vendas_agro` (`quantidade`, `estoque`)
* **Regra de Cálculo:** `SUM(quantidade)` sobre os registros ativos.
* **Filtros:** `estoque = TRUE` (apenas registros disponíveis).
* **Unidade de Medida:** Unidades físicas.
* **Resultado Obtido:** **5.681 unidades**.
* **Interpretação Gerencial:** Demonstra a capacidade física imediata de expedição da AgroTech Solutions, equivalente a 76,91% de todas as 7.387 unidades cadastradas na base.

### KPI 05 — Valor potencial do estoque disponível
* **Objetivo:** Quantificar o montante financeiro potencial representado pelos produtos disponíveis em estoque.
* **Tabela e Colunas:** `tb_vendas_agro` (`quantidade`, `valor_unitario`, `estoque`)
* **Regra de Cálculo:** `ROUND(SUM(quantidade * valor_unitario), 2)`.
* **Filtros:** `estoque = TRUE` (apenas registros disponíveis).
* **Unidade de Medida:** Reais (`R$`).
* **Resultado Obtido:** **R$ 769.784,00**.
* **Interpretação Gerencial:** Representa o potencial máximo de receita bruta caso todo o estoque disponível atual seja comercializado pelos preços unitários vigentes.

### KPI 06 — Valor do estoque por fornecedor
* **Objetivo:** Analisar a concentração financeira do estoque disponível entre os fornecedores parceiros.
* **Tabela e Colunas:** `tb_vendas_agro` (`fornecedor`, `quantidade`, `valor_unitario`, `estoque`)
* **Regra de Cálculo:** Soma financeira por fornecedor e percentual sobre o total disponível via subquery:
  * *Numerador:* `SUM(quantidade * valor_unitario)` agrupado por `fornecedor`.
  * *Denominador:* `(SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro WHERE estoque = TRUE)` (R$ 769.784,00).
  * *Tratamento de divisão por zero:* Denominador garantido pela existência de 48 registros ativos com valores positivos.
* **Filtros:** `estoque = TRUE` (apenas registros disponíveis).
* **Unidade de Medida:** Reais (`R$`) e Percentual (`%`).
* **Resultados Obtidos:**
  * **Campo Verde:** R$ 227.648,00 (**29,57%**)
  * **AgroMax:** R$ 114.697,80 (**14,90%**)
  * **Solo Forte:** R$ 112.909,00 (**14,67%**)
  * **BioPlant:** R$ 111.797,20 (**14,52%**)
  * **NutriCampo:** R$ 104.749,70 (**13,61%**)
  * **AgroSul:** R$ 97.982,30 (**12,73%**)
* **Interpretação Gerencial:** A **Campo Verde** concentra quase um terço de todo o valor potencial disponível, exigindo atenção especial na gestão de relacionamento e risco de abastecimento.

### KPI 07 — Produtos acima do preço médio geral
* **Objetivo:** Identificar os registros de maior valor unitário que superam a média geral de preços da empresa.
* **Tabela e Colunas:** `tb_vendas_agro` (`fornecedor`, `categoria`, `valor_unitario`)
* **Regra de Cálculo:** Seleção dos registros onde `valor_unitario > (SELECT AVG(valor_unitario) FROM tb_vendas_agro)` (Média geral = **R$ 253,88**).
* **Filtros:** Subquery comparativa sobre todos os 68 registros da base.
* **Unidade de Medida:** Reais (`R$`) e contagem de registros filtrados.
* **Resultado Obtido:** **18 registros** acima de R$ 253,88 (variando de **R$ 275,00** a **R$ 980,00**), pertencentes exclusivamente às categorias **Defensivos** (12 registros) e **Fertilizantes** (6 registros).
* **Interpretação Gerencial:** Evidencia que os itens de maior ticket unitário estão concentrados em insumos químicos e nutricionais, demandando controles mais rígidos de armazenagem e crédito.

### KPI 08 — Categoria mais registrada
* **Objetivo:** Identificar a categoria predominante em variedade de cadastros no portfólio da empresa.
* **Tabela e Colunas:** `tb_vendas_agro` (`categoria`)
* **Regra de Cálculo:** `COUNT(*)` agrupado por `categoria`, ordenado decrescentemente com `LIMIT 1`.
* **Filtros:** Nenhum filtro `WHERE` (considera todos os 68 registros).
* **Unidade de Medida:** Registros.
* **Resultado Obtido:** **Grãos** com **16 registros** (23,53% do portfólio).
* **Interpretação Gerencial:** Confirma a liderança cadastral do segmento de Grãos na operação da AgroTech Solutions, consolidando-o como carro-chefe do catálogo.

### KPI 09 — Quantidade de unidades por estado
* **Objetivo:** Mapear a distribuição física do estoque disponível pelas unidades federativas.
* **Tabela e Colunas:** `tb_vendas_agro` (`estado`, `quantidade`, `estoque`)
* **Regra de Cálculo:** Soma de unidades por estado e percentual sobre o volume físico total disponível via subquery:
  * *Numerador:* `SUM(quantidade)` agrupado por `estado`.
  * *Denominador:* `(SELECT SUM(quantidade) FROM tb_vendas_agro WHERE estoque = TRUE)` (5.681 unidades).
  * *Tratamento de divisão por zero:* Denominador garantido pela soma positiva das unidades ativas na base tratada.
* **Filtros:** `estoque = TRUE` (apenas registros disponíveis).
* **Unidade de Medida:** Unidades físicas e Percentual (`%`).
* **Resultados Obtidos:**
  * **PR:** 1.777 unidades (**31,28%**)
  * **MT:** 1.510 unidades (**26,58%**)
  * **MS:** 768 unidades (**13,52%**)
  * **GO:** 459 unidades (**8,08%**)
  * **SC:** 390 unidades (**6,86%**)
  * **MG:** 320 unidades (**5,63%**)
  * **RS:** 265 unidades (**4,66%**)
  * **SP:** 192 unidades (**3,38%**)
* **Interpretação Gerencial:** **Paraná (31,28%)** e **Mato Grosso (26,58%)** concentram **57,86%** de todas as unidades físicas disponíveis, refletindo o peso dos polos agrícolas do Sul e Centro-Oeste na logística da empresa.

### KPI 10 — Valor potencial dos produtos indisponíveis
* **Objetivo:** Comparar o capital potencial imobilizado em produtos indisponíveis frente ao estoque ativo.
* **Tabela e Colunas:** `tb_vendas_agro` (`quantidade`, `valor_unitario`, `estoque`)
* **Regra de Cálculo:** `ROUND(SUM(quantidade * valor_unitario), 2)` para itens inativos comparado via subquery ao montante dos itens ativos.
* **Filtros:** `estoque = FALSE` na consulta principal e `estoque = TRUE` na subquery comparativa.
* **Unidade de Medida:** Reais (`R$`).
* **Resultado Obtido:** **R$ 326.690,50** (valor indisponível) versus **R$ 769.784,00** (valor disponível).
* **Interpretação Gerencial:** Mostra que 29,79% do valor potencial total cadastrado na empresa (R$ 1.096.474,50) está temporariamente indisponível para venda, representando uma relevante oportunidade de destravamento financeiro.

---

## 6. Conclusão Gerencial

Com base na análise integrada dos 10 indicadores, destacam-se os **3 KPIs mais relevantes** para orientar as decisões imediatas da diretoria da AgroTech Solutions:

1. **KPI 03 — Percentual de Disponibilidade (70,59%):** É o principal termômetro da saúde comercial do portfólio. Revela que 29,41% dos registros cadastrados (20 produtos) não podem ser vendidos no momento, apoiando decisões urgentes de reposição de estoque e revisão da política de bloqueio de defensivos.
2. **KPI 05 & KPI 10 — Valor Potencial do Estoque Disponível (R$ 769.784,00) vs. Indisponível (R$ 326.690,50):** Traduzem a operação física em impacto financeiro direto. Demonstram que há quase R$ 327 mil em potencial comercial travado em itens indisponíveis, orientando a diretoria sobre onde priorizar capital de giro e desbloqueios estratégicos.
3. **KPI 09 — Quantidade de Unidades Disponíveis por Estado (57,86% no PR e MT):** É fundamental para o planejamento logístico e de armazenagem. Ao evidenciar que mais da metade do volume físico está concentrada no Paraná (1.777 un.) e no Mato Grosso (1.510 un.), permite otimizar rotas de frete, dimensionar centros de distribuição e corrigir eventuais subabastecimentos em praças como São Paulo (3,38%) e Rio Grande do Sul (4,66%).