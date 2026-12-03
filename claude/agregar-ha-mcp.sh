#!/bin/bash
# Lee el token de HA por la entrada estandar y conecta el Claude de Serv1 al MCP de Home Assistant.
read -r T
[ ${#T} -ge 100 ] || { echo "token invalido"; exit 1; }
~/.local/bin/claude mcp remove home-assistant -s user >/dev/null 2>&1
~/.local/bin/claude mcp add --transport http home-assistant http://localhost:8123/api/mcp --header "Authorization: Bearer $T" --scope user | grep -v -i bearer
sudo systemctl restart claude-rc && echo "Remote Control reiniciado"
