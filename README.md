# 🔒 ISO 27001 Hardened SSH Governance Suite

Suite de hardening y auditoría automatizada diseñada para alinear servicios SSH y Nginx bajo los lineamientos de la norma *ISO/IEC 27001* y *CIS Benchmarks*.

## 🚀 Características Implementadas

### SSH Hardening (configs/hardened.conf)
* *Acceso de Root Inhabilitado:* Prevención de ataques dirigidos al superusuario (PermitRootLogin no).
* *Autenticación Estricta por Llaves:* Inactivación de contraseñas (PasswordAuthentication no).
* *Cifrado Robusto:* Algoritmos de curva elíptica moderna (Ed25519, Curve25519, ChaCha20-Poly1305).
* *Banner Legal Antifraude:* Advertencia explícita previa a la autenticación (/etc/issue.net).

## 🛠️ Auditoría Automática

Ejecución del script de validación:

```bash
chmod +x scripts/audit_hardening.sh
./scripts/audit_hardening.sh   
# 🔒 ISO 27001 Hardened SSH Governance Suite

Suite de hardening y auditoría automatizada diseñada para alinear servicios SSH y Nginx bajo los lineamientos de la norma *ISO/IEC 27001* y *CIS Benchmarks*.

## 🚀 Características Implementadas

### SSH Hardening (configs/hardened.conf)
* *Acceso de Root Inhabilitado:* Prevención de ataques dirigidos al superusuario (PermitRootLogin no).
* *Autenticación Estricta por Llaves:* Inactivación de contraseñas (PasswordAuthentication no).
* *Cifrado Robusto:* Algoritmos de curva elíptica moderna (Ed25519, Curve25519, ChaCha20-Poly1305).
* *Banner Legal Antifraude:* Advertencia explícita previa a la autenticación (/etc/issue.net).

## 🛠️ Auditoría Automática

Ejecución del script de validación:

```bash
chmod +x scripts/audit_hardening.sh
./scripts/audit_hardening.sh



# ISO 27001 Hardened SSH & MFA Governance Suite

![Linux](https://img.shields.io/badge/OS-Kali_Linux-blue?logo=kalilinux)
![Security](https://img.shields.io/badge/Standard-ISO_27001-green)
![MFA](https://img.shields.io/badge/Auth-MFA_TOTP-orange)

Implementación y endurecimiento (Hardening) de un servidor OpenSSH bajo controles de la norma *ISO/IEC 27001*, integrando autenticación multifactor estricta (MFA), banner de advertencia legal, cambio de puerto no estándar y defensa activa contra ataques de fuerza bruta mediante Fail2ban.

---

## 🔒 Arquitectura de Seguridad Implementada

El acceso remoto requiere la convergencia de 3 factores independientes (MFA):
1. *Factor de Posesión:* Criptografía de clave pública (*Ed25519*).
2. *Factor de Conocimiento:* Contraseña de usuario local (pam_unix).
3. *Factor Inherente / Dinámico:* Token temporal de un solo uso (*TOTP - 6 dígitos*) vía Google Authenticator / pam_google_authenticator.

---

## 🛠️ Controles y Configuraciones Aplicadas

### 1. Banner Legal y Directivas SSH (/etc/ssh/sshd_config)
- *Aviso de Advertencia:* Notificación explicita de acceso restringido y monitoreo bajo ISO 27001 antes del prompt de autenticación.
- *Puerto No Estándar:* Modificado del puerto 22 al puerto 2222 para mitigar escaneos masivos de botnets.
- *Root Restringido:* PermitRootLogin no para forzar trazabilidad de identidad individual con cuentas no privilegiadas.
- *Autenticación Multinivel:*
  text
  Port 2222
  PermitRootLogin no
  KbdInteractiveAuthentication yes
  UsePAM yes
  AuthenticationMethods publickey,keyboard-interactive
  Banner /etc/issue.net
  

### 2. Módulo de Autenticación PAM (/etc/pam.d/sshd)
Integración de la librería TOTP mediante la inclusión de la directiva de verificación obligatoria:
text
auth required pam_google_authenticator.so secret=/home/${USER}/.google_authenticator user=root nullok


### 3. Prevención de Intrusiones con Fail2ban (/etc/fail2ban/jail.local)
Protección contra ataques de fuerza bruta leyendo eventos directamente desde systemd-journald:
ini
[sshd]
enabled = true
port = 2222
filter = sshd
backend = systemd
maxretry = 2
findtime = 300
bantime = 3600


---

## 📑 Auditoría y Validación de Eventos

Monitoreo de trazas en tiempo real para validación de acceso mediante journalctl:

bash
sudo journalctl -u ssh -f


*Muestras de Logs Auditados:*
- *Rechazo por MFA incorrecto:* sshd(pam_google_auth): Invalid verification code for hdz
- *Fallo PAM:* sshd-session: error: PAM: Authentication failure for hdz
- *Conexión Aprobada:* sshd(pam_google_auth): Accepted google_authenticator for hdz
- *Apertura de Sesión:* pam_unix(sshd:session): session opened for user hdz

---

## 🚀 Despliegue Rápido

1. Clonar el repositorio.
2. Configurar Google Authenticator en el host objetivo:
   bash
   google-authenticator
   
3. Reiniciar servicios de autenticación y firewall:
   bash
   sudo systemctl restart ssh fail2ban
   
