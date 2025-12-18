# Imagem base
FROM python:3.12-slim

#Variaveis de ambiente
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Diretorio de trabalho dentro do container
WORKDIR /app

# Copia dependencias
COPY requirements.txt .

# Instala dependencias
RUN pip install --upgrade pip \
    && pip install -r requirements.txt 

# Copia projeto
COPY . . 

# Porta usada pelo Django
EXPOSE 8000

# Comando padrão
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]



