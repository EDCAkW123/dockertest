FROM python:3.12-slim

RUN echo ">>> [BUILD] Старт сборки"

RUN echo ">>> [BUILD] Проверка окружения" \
    && (command_which_never_exists || { \
           echo ">>> [BUILD] ОШИБКА: команда не найдена, прерываем сборку"; \
           exit 1; \
       })

RUN echo ">>> [BUILD] Этот шаг уже никогда не выполнится"


# Команда запуска приложения
CMD ["python", "app.py"]

