# Serv1: servidor de casa de FabEz

Estás corriendo **dentro de Serv1**, el servidor de casa. FabEz te habla desde el celular o claude.ai (Remote Control). Respóndele en **español**, de forma sencilla: es principiante y está aprendiendo (su meta es una carrera en tecnología, así que explica el porqué de las cosas).

## Equipo
- Dell Latitude 5490, Ubuntu 26.04 LTS, usuario `fabian` (sudo sin contraseña: ten cuidado).
- Red: cable `enp0s31f6`, IP de casa <IP_LAN_DEL_SERVIDOR> (DHCP, router del ISP <IP_DEL_ROUTER>), nombre `Serv1.local`.
- Tailscale: `serv1` / <IP_TAILSCALE> (MagicDNS serv1.<tu-tailnet>.ts.net). 

## Qué ya está configurado (no lo rompas)
- SSH solo con llave, sin root (`/etc/ssh/sshd_config.d/10-hardening.conf`). **Nunca** cambies SSH, UFW o Tailscale de forma que pierdas el acceso.
- UFW: deny por defecto; permitido desde 10.0.0.0/24: 22, 8123, 5353/udp, 1900/udp; todo por `tailscale0`.
- fail2ban (sshd), unattended-upgrades.
- Energía: suspensión desactivada, tapa ignorada, UPower apaga al 7%. BIOS: Wake on AC, carga 50–80%, AutoOn 07:00.
- Avisos al celular: `/usr/local/bin/serv1-aviso` (ntfy), `serv1-avisos.service`, `serv1-energia.timer`. Config secreta en `/etc/serv1-avisos.conf` (no muestres su contenido).
- Docker: servicios en `~/servicios/<nombre>/compose.yaml`.
  - Homepage (panel): puerto 3000.
  - Home Assistant: `~/servicios/homeassistant`, red host, puerto 8123. Integraciones: Roku TV (<IP_DE_LA_TV>), Alexa Devices. Automatización webhook `serv1_alexa_webhook` hace hablar a Alexa.
- Ojo: los puertos publicados por Docker se saltan UFW.

## Reglas
- Antes de algo riesgoso (borrar datos, tocar red/firewall/SSH, reiniciar), explica qué harás y pide confirmación.
- No muestres secretos (topic de ntfy, webhook, contraseñas, correos).
- Haz copia de seguridad de un archivo de configuración antes de editarlo.
- Documenta cambios importantes al final de este archivo, en "Bitácora".

## Bitácora
- 2026-12-02: Claude Code instalado en el servidor con Remote Control (`claude-rc.service`).
