FROM prom/prometheus:latest

# Copiamos tu config
COPY prometheus.yml /etc/prometheus/prometheus.yml

# Render asigna un $PORT dinámico
ENV PORT=9090

# Exponemos el puerto que Prometheus usará
EXPOSE 9090

# Ejecutamos Prometheus escuchando en el puerto correcto
CMD [ "--config.file=/etc/prometheus/prometheus.yml", \
      "--storage.tsdb.path=/prometheus", \
      "--web.listen-address=0.0.0.0:9090", \
      "--web.enable-lifecycle" ]
