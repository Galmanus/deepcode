#!/bin/bash

# =============================
# DeepCode + OpenRouter Setup
# =============================

API_KEY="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"

echo "[1/4] Instalando DeepCode..."
pip install --upgrade pip
pip install deepcode-hku

echo "[2/4] Criando mcp_agent.secrets.yaml..."
cat > mcp_agent.secrets.yaml <<EOF
openai:
  api_key: "$API_KEY"
  base_url: "https://openrouter.ai/api/v1"
anthropic:
  api_key: ""
EOF

echo "[3/4] Criando mcp_agent.config.yaml..."
cat > mcp_agent.config.yaml <<EOF
llm:
  default_model: "openrouter/z-ai/glm-4.5-air:free"
  temperature: 0.7
  max_tokens: 4096
EOF

echo "[4/4] Iniciando DeepCode..."
deepcode

