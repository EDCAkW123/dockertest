FROM python:3.12-slim

# Лог: старт сборки
RUN echo ">>> [BUILD] Начало сборки Docker-образа"

# Установка системных зависимостей
RUN echo ">>> [BUILD] Установка системных пакетов" \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Рабочая директория
WORKDIR /app

# Копируем зависимости
RUN echo ">>> [BUILD] Копирование requirements.txt"
COPY requirements.txt .

# Установка Python-зависимостей
RUN echo ">>> [BUILD] Установка Python-зависимостей" \
    && pip install --no-cache-dir -r requirements.txt

# Копируем исходники приложения
RUN echo ">>> [BUILD] Копирование исходников приложения"
COPY . .

# Финальный лог сборки
RUN echo ">>> [BUILD] Сборка завершена успешно"

# Timeweb Apps обычно прокидывает порт через переменную окружения PORT
ENV PORT=8000

# Команда запуска приложения
CMD ["python", "app.py"]

