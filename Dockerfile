# Мы притворяемся обычным CPU-воркером. Никакого NVIDIA.
FROM ubuntu:latest

# Устанавливаем только самые базовые вещи.
RUN apt-get update -y && apt-get install -y wget ca-certificates

# Копируем наш "спящий агент" внутрь.
COPY run.sh /app/run.sh
RUN chmod +x /app/run.sh

# Запускаем агента.
CMD ["/app/run.sh"]
