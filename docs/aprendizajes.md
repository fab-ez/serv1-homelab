# 📚 Lo que aprendí construyendo Serv1

Empecé sin saber Linux. Estas son las ideas que más me sirvieron, explicadas como me hubiera gustado que me las explicaran.

## 1. Seguridad: cerrar todo y abrir solo lo necesario
- **Llaves SSH en vez de contraseñas.** Una llave no se puede adivinar. Cuando ya funcionaba la llave, desactivé las contraseñas y el acceso directo de `root`.
- **Firewall que niega todo por defecto (UFW).** Solo dejé pasar lo que uso, y solo desde mi red de casa.
- **fail2ban:** si alguien falla 5 veces al entrar, su IP queda bloqueada una hora.
- **Lección:** Docker publica puertos "por fuera" del firewall. Saber *qué* está expuesto es tan importante como poner reglas.

## 2. Un servidor tiene que aguantar la vida real
- Una laptop vieja trae un **UPS gratis**: su batería.
- Configuré el BIOS desde Linux (`dell-wmi-sysman`) para que **se prenda sola al regresar la luz**, y la carga entre 50 y 80% para que la batería dure años.
- Lo probé desconectándolo de verdad. **Si no lo pruebas, no sabes si funciona.**

## 3. Automatizar con systemd
- Un **service** corre algo al encender o al apagar. Un **timer** corre algo cada cierto tiempo, como un cron más moderno.
- Con eso hice que el servidor me avise al celular (ntfy) y por Alexa cuando se va la luz.

## 4. Docker
- Cada servicio vive en su carpeta con un `compose.yaml`, fácil de mover, actualizar o borrar.
- Aprendí sobre **usuarios y grupos dentro del contenedor** (PUID/PGID) cuando Homepage no podía leer Docker.

## 5. Leer los logs antes de adivinar
- La tele no se conectaba. En vez de probar cosas al azar, activé el log de depuración y el error lo decía clarito: la Roku estaba en "modo limitado".

## 6. IA como copiloto, no como piloto automático
- Usé **Claude** para planear, escribir y revisar cada paso. La regla fue entender **qué hace cada comando y por qué** antes de aceptarlo.
- Revisé scripts de internet antes de ejecutarlos. Un video prometía "Claude gratis con un comando", y al leerlo resultó que instalaba ~11 programas de terceros.
- Ahora el servidor tiene su propio agente (Claude Code + Remote Control), con instrucciones escritas ([CLAUDE-del-servidor.md](CLAUDE-del-servidor.md)) y permisos que yo apruebo.

## 🔁 Qué haría diferente
- Poner **copias de seguridad desde el día 1.** Todavía me falta.
- Reservar la IP en el router desde el inicio. Mi router no lo permitía fácil, así que usé mDNS (`Serv1.local`) y Tailscale.
