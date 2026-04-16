FROM node:22-slim

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

RUN npm install -g openclaw

WORKDIR /root
RUN mkdir -p /root/.openclaw

COPY openclaw.json /root/.openclaw/openclaw.json

EXPOSE 28008

CMD ["openclaw", "gateway", "run", "--port", "28008"]
