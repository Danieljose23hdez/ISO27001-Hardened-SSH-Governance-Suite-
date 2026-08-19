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
