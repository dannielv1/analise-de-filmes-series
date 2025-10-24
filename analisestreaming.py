import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Conexão com o bando de dados
conexao = mysql.connector.connect(
    host='localhost',
    user='root',
    password='',
    database='analisestreaming',
)

# Inicialização
cursor = conexao.cursor()

# Analisar os 5 conteúdos mais bem avaliados
comando_top5 = """
SELECT s.Titulo, AVG(a.Nota) AS Media_Nota, COUNT(a.ID_Avaliacao) AS Numero_Avaliacoes
FROM streamings s
JOIN avaliacoes a ON s.ID = a.ID_Conteudo
GROUP BY s.ID, s.Titulo
ORDER BY Media_Nota DESC
LIMIT 5;
"""
cursor.execute(comando_top5)
resultado_top5 = cursor.fetchall()

# Exibir os resultados no console
print("Top 5 conteúdos mais avaliados:")
for linha in resultado_top5:
    print(f"Título: {linha[0]}, Média da Nota: {linha[1]}, Número de Avaliações: {linha[2]}")

# Converter para o DataFrame do pandas
df_top5 = pd.DataFrame(resultado_top5, columns=['Titulo', 'Media_Nota', 'Numero_Avaliacoes'])


# Comando para o número de avaliações por usuário
comando_avaliacoes_por_usuario = """
SELECT u.Nome_Usuario, COUNT(a.ID_Avaliacao) AS Numero_Avaliacoes
FROM usuarios u
LEFT JOIN avaliacoes a ON u.ID_Usuario = a.ID_Usuario
GROUP BY u.ID_Usuario, u.Nome_Usuario
ORDER BY Numero_Avaliacoes DESC;
"""
cursor.execute(comando_avaliacoes_por_usuario)

resultado_avaliacoes = cursor.fetchall()

# Exibir os resultados no console
print("Número de avaliações por usuário:")
for linha in resultado_avaliacoes:
    print(f"Usuário: {linha[0]}, Número de Avaliações: {linha[1]}")

# Converter para DataFrame do pandas
df_avaliacoes = pd.DataFrame(resultado_avaliacoes, columns=['Nome_Usuario', 'Numero_Avaliacoes'])
print(df_avaliacoes)

# Criar um gráfico de barras
plt.figure(figsize=(10, 6))
sns.barplot(data=df_avaliacoes, x='Nome_Usuario', y='Numero_Avaliacoes', palette='coolwarm')
plt.title('Número de Avaliações por Usuário')
plt.xlabel('Usuário')
plt.ylabel('Número de Avaliações')
plt.xticks(rotation=45)
plt.show()

# Encerra a conexão
cursor.close()
conexao.close()