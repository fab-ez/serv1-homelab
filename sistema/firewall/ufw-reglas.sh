#!/bin/bash
# Firewall de Serv1 (UFW): todo cerrado por defecto, solo lo necesario desde la red de casa.
# Cambia RED_CASA por el rango de tu red local.
set -e
RED_CASA="10.0.0.0/24"

sudo ufw default deny incoming
sudo ufw default allow outgoing

sudo ufw allow from "$RED_CASA" to any port 22   proto tcp comment 'SSH desde la red de casa'
sudo ufw allow from "$RED_CASA" to any port 8123 proto tcp comment 'Home Assistant'
sudo ufw allow from "$RED_CASA" to any port 5353 proto udp comment 'mDNS descubrimiento'
sudo ufw allow from "$RED_CASA" to any port 1900 proto udp comment 'SSDP descubrimiento'
sudo ufw allow in on tailscale0 comment 'Tailscale'

sudo ufw enable
sudo ufw status numbered

# Ojo: los puertos que publica Docker (ej. Homepage en 3000) se saltan UFW.
