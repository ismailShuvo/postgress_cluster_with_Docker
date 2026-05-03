FROM postgres:15

RUN apt-get update && apt-get install -y \
    python3 python3-venv python3-pip python3-dev gcc \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /venv
RUN /venv/bin/pip install --upgrade pip && \
    /venv/bin/pip install "patroni[etcd]" psycopg2-binary

ENV PATH="/venv/bin:$PATH"


# Fix permissions

# Switch to postgres user
USER postgres

CMD ["patroni", "/patroni.yml"]