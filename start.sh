#!/bin/sh
set -eu

: "${XACTIONS_MCP_TOKEN:?Set a private XACTIONS_MCP_TOKEN before starting MCP}"

export XACTIONS_MODE=local
export XACTIONS_MCP_REQUIRE_APPROVAL=1
export XACTIONS_MCP_EXCLUDE=writes,automation
export XACTIONS_MCP_TOOLS="${XACTIONS_MCP_TOOLS:-x_get_profile,x_get_tweets,x_get_article,x_list_platforms,x_api_list_operations,x_api_describe,x_api_get}"

exec node /app/src/mcp/server.js --http --host 0.0.0.0 --port "${PORT:-10000}"
