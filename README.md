# 🛒 Brazilian E-Commerce Data Engineering (Olist)

Este projeto demonstra a construção de uma fundação de engenharia de dados e modelagem relacional a partir do zero, utilizando o dataset público da Olist (maior loja de departamentos dos marketplaces brasileiros). 

O foco principal é o design de arquitetura de banco de dados, tratamento de tipos de dados rigorosos e extração automatizada via API.

## 🚀 Tecnologias Utilizadas
* **Banco de Dados:** PostgreSQL
* **Linguagem:** Python 3
* **Bibliotecas:** `kagglehub`, `pandas`
* **Ambiente:** Linux (Zorin OS) / pgAdmin

## 📂 Estrutura do Projeto

* `kaggle.py`: Script de automação para download e extração dos dados brutos diretamente da API do Kaggle.
* `requirements.txt`: Dependências do ambiente virtual Python.
* `sql/01_criacao_tabelas.sql`: Modelagem física do banco de dados (DDL), definindo chaves primárias, estrangeiras (compostas) e tipagem rigorosa para otimização de espaço.
* `sql/02_importacao_dados.sql`: Scripts otimizados utilizando o comando nativo `COPY` do PostgreSQL para inserção massiva de dados em segundos.
* `sql/03_consultas_auditoria.sql`: Queries de validação de volumetria e testes de integridade relacional.

## ⚙️ Como Executar

**1. Configurar o ambiente Python e baixar os dados:**
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python kaggle.py