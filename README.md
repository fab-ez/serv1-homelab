# 🖥️ Serv1: mi servidor de casa

> **EN:** A home server built from an old Dell Latitude 5490 laptop running Ubuntu Server-style. Includes hardened SSH, a firewall, survival through power outages with phone alerts, Docker services (dashboard + Home Assistant), smart-home automations with Alexa and a Roku TV, secure remote access over Tailscale, and an always-on Claude AI agent that manages the server via MCP.

Convertí una **laptop vieja** en un servidor que trabaja 24/7 en mi casa. Es **seguro**, **sobrevive a los apagones**, **me avisa al celular** y **controla mi casa inteligente**. Además tiene un **agente de IA** (Claude) viviendo dentro, que puedo usar desde mi celular para administrarlo.

Lo construí desde cero, aprendiendo Linux, redes y Docker en el camino, con Claude como copiloto. En [docs/aprendizajes.md](docs/aprendizajes.md) cuento qué aprendí y qué haría diferente.

---

## 🧩 Cómo está armado

```mermaid
flowchart LR
    subgraph Casa["🏠 Red de casa"]
        PC["💻 PC (Windows)"]
        Alexa["🔊 Echo Show / Echo Dots"]
        TV["📺 TV TCL Roku"]
        subgraph Serv1["🖥️ Serv1: Latitude 5490, Ubuntu 26.04"]
            FW["🧱 UFW + fail2ban"]
            HP["📊 Homepage :3000"]
            HA["🏠 Home Assistant :8123"]
            AV["⚡ Avisos de energía"]
            CL["🤖 Claude Code (Remote Control)"]
        end
    end
    Cel["📱 Celular"]
    PC -- "SSH (solo llave)" --> FW
    HA <--> Alexa
    HA <--> TV
    AV -- "ntfy" --> Cel
    AV -- "webhook" --> HA
    CL -- "MCP" --> HA
    Cel -. "Tailscale (VPN)" .-> Serv1
    Cel -. "app de Claude" .-> CL
```

## ✨ Qué hace

| | Función | Cómo |
|---|---|---|
| 🔐 | **Seguridad** | SSH solo con llave y sin root, firewall que cierra todo por defecto, bloqueo de ataques de fuerza bruta y actualizaciones automáticas |
| ⚡ | **Resistente a apagones** | La batería de la laptop funciona como UPS. Se apaga de forma segura al 7% y **se prende sola** cuando regresa la luz (Wake on AC). La carga se mantiene entre 50 y 80% para cuidar la batería |
| 📲 | **Avisos al celular** | Notificaciones push cuando se va o regresa la luz, cuando baja la batería y cuando enciende o se apaga. **Alexa también lo dice en voz alta** (solo de día) |
| 📊 | **Panel de control** | Homepage: CPU, RAM, temperatura, disco y estado de los contenedores |
| 🏠 | **Casa inteligente** | Home Assistant controla la tele Roku y las Alexa. Por ejemplo, prende las luces al anochecer y las apaga al amanecer |
| 🌎 | **Acceso remoto seguro** | Tailscale: entro desde cualquier lugar **sin abrir puertos** en el router |
| 🤖 | **Agente de IA** | Claude Code corre siempre en el servidor (Remote Control). Lo uso desde la app del celular y controla la casa por el servidor **MCP** de Home Assistant |

## 📁 Qué hay en este repo

```
sistema/
  ssh/10-hardening.conf          SSH: solo llave, sin root, máx. 3 intentos
  fail2ban/jail.local            bloquea IPs que fallan 5 veces en 10 min (1 h)
  firewall/ufw-reglas.sh         reglas del firewall, comentadas
  energia/                       nunca suspender, ignorar la tapa, apagar al 7%
avisos/
  serv1-aviso                    script: avisos de encendido, apagado, luz y batería
  serv1-avisos.service           avisa al encender y al apagar
  serv1-energia.service/.timer   revisa la luz y la batería cada 30 s
  serv1-avisos.conf.example      plantilla de configuración (los secretos no están aquí)
servicios/
  homepage/                      panel de control (Docker)
  homeassistant/                 Home Assistant (Docker) + automatizaciones
claude/
  claude-rc.service              mantiene Claude Remote Control siempre encendido
  agregar-ha-mcp.sh              conecta Claude al MCP de Home Assistant (token por stdin)
docs/
  aprendizajes.md                qué aprendí, problemas que resolví
  CLAUDE-del-servidor.md         instrucciones que sigue el agente de IA dentro del servidor
```

> 🔒 **Sin secretos:** los tokens, el topic de ntfy, el ID del webhook, las IPs y los IDs de dispositivos se reemplazaron por `<MARCADORES>`.

## 🛠️ Tecnologías

`Ubuntu 26.04` · `systemd` · `OpenSSH` · `UFW` · `fail2ban` · `Docker Compose` · `Homepage` · `Home Assistant` · `Tailscale` · `ntfy` · `Bash` · `Claude Code` · `MCP` · `Dell BIOS desde Linux (dell-wmi-sysman)`

## 🧯 Problemas reales que resolví

- **Homepage no podía leer Docker:** el contenedor cambia a otro usuario y grupo (PUID/PGID). Se arregló usando como PGID el grupo `docker` del host.
- **Home Assistant no conectaba con la tele:** el log de depuración mostró `403 ECP command not allowed in Limited mode`. Había que cambiar el "Control por apps móviles" de la Roku a *Permisivo*.
- **SSH se colgaba:** `Serv1.local` resolvía a IPv6, que el firewall bloquea. Se forzó IPv4 (`AddressFamily inet`).
- **Docker se salta el firewall:** los puertos publicados por Docker no pasan por UFW. Por eso solo se publican en IPv4, para la red local y Tailscale, y nunca se abren en el router.

## 🗺️ Siguientes pasos

- [ ] Copias de seguridad automáticas (Backrest / restic)
- [ ] Monitoreo con Uptime Kuma, con alertas por ntfy
- [ ] Pipeline de clips de stream con agentes de IA

---

Hecho por **[FabEz](https://github.com/fab-ez)** · también transmito en [Twitch](https://twitch.tv/Fab_ez) 🐺
