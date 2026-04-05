#!/bin/bash
# DeerFlow Hugging Face Space startup script
# This script sets up the environment and starts all services via supervisord

set -e

echo "=== DeerFlow HF Space Startup ==="

# Create .env file from HF Space secrets (environment variables)
ENV_FILE="/app/.env"
echo "# Auto-generated from HF Space secrets" > "$ENV_FILE"

# Required
if [ -n "$FIREWORKS_API_KEY" ]; then
    echo "FIREWORKS_API_KEY=$FIREWORKS_API_KEY" >> "$ENV_FILE"
    echo "[OK] FIREWORKS_API_KEY is set"
else
    echo "[WARN] FIREWORKS_API_KEY is not set - LLM calls will fail"
fi

# Optional API keys
[ -n "$TAVILY_API_KEY" ] && echo "TAVILY_API_KEY=$TAVILY_API_KEY" >> "$ENV_FILE"
[ -n "$JINA_API_KEY" ] && echo "JINA_API_KEY=$JINA_API_KEY" >> "$ENV_FILE"
[ -n "$OPENAI_API_KEY" ] && echo "OPENAI_API_KEY=$OPENAI_API_KEY" >> "$ENV_FILE"
[ -n "$ANTHROPIC_API_KEY" ] && echo "ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY" >> "$ENV_FILE"
[ -n "$GEMINI_API_KEY" ] && echo "GEMINI_API_KEY=$GEMINI_API_KEY" >> "$ENV_FILE"
[ -n "$DEEPSEEK_API_KEY" ] && echo "DEEPSEEK_API_KEY=$DEEPSEEK_API_KEY" >> "$ENV_FILE"

# Copy config files if not already present
if [ ! -f /app/backend/config.yaml ]; then
    cp /app/config.hf.yaml /app/backend/config.yaml
    echo "[OK] config.yaml created from config.hf.yaml"
fi

if [ ! -f /app/backend/extensions_config.json ]; then
    cp /app/extensions_config.example.json /app/backend/extensions_config.json
    echo "[OK] extensions_config.json created"
fi

# Create data directory
mkdir -p /app/backend/.deer-flow/threads

# Generate BETTER_AUTH_SECRET if not set
if [ -z "$BETTER_AUTH_SECRET" ]; then
    export BETTER_AUTH_SECRET=$(python3 -c "import secrets; print(secrets.token_hex(32))")
    echo "[OK] BETTER_AUTH_SECRET generated"
fi

# Source .env for all child processes
set -a
source "$ENV_FILE"
set +a

echo "=== Starting services via supervisord ==="
exec supervisord -c /app/supervisord.hf.conf
