import kagglehub
import os
import shutil

# 1. Faz o download de todo o dataset (todos os CSVs)
# O kagglehub baixa para uma pasta de cache oculta do sistema
print("Iniciando download do dataset da Olist...")
path_cache = kagglehub.dataset_download("olistbr/brazilian-ecommerce")
print(f"Download concluído! Arquivos temporários em: {path_cache}")

# 2. Copia os arquivos para a pasta do seu projeto para facilitar
pasta_destino = "./dados_olist"

if not os.path.exists(pasta_destino):
    os.makedirs(pasta_destino)

# Move os CSVs do cache para a sua pasta local
for arquivo in os.listdir(path_cache):
    caminho_completo = os.path.join(path_cache, arquivo)
    if os.path.isfile(caminho_completo):
        shutil.copy(caminho_completo, pasta_destino)

print(f"Pronto! Todos os arquivos CSV foram copiados para a pasta: {pasta_destino}")