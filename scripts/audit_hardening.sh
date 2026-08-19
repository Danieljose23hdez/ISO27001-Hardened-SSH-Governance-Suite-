#!/bin/bash
# Script de Auditoria Automatizada - ISO 27001 / Hardening Lab

echo -e "\n=== 1. AUDITORÍA NGINX WAF (Reglas ModSecurity/Custom) ==="
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" -A "sqlmap" http://127.0.0.1/)
if [ "$HTTP_CODE" -eq 403 ]; then
    echo -e "[+] Nginx WAF: PASÓ (Bloquea User-Agent malicioso con HTTP $HTTP_CODE)"
else
    echo -e "[-] Nginx WAF: FALLÓ (Código de respuesta: $HTTP_CODE)"
fi

echo -e "\n=== 2. AUDITORÍA SSH HARDENING ==="
# Test Root Login
ssh -o BatchMode=yes root@127.0.0.1 2>&1 | grep -q "Permission denied"
if [ $? -eq 0 ]; then
    echo -e "[+] SSH Root Login: PASÓ (Acceso denegado a root)"
else
    echo -e "[-] SSH Root Login: FALLÓ"
fi

# Test Password Authentication
ssh -o BatchMode=yes -o PubkeyAuthentication=no hdz@127.0.0.1 2>&1 | grep -q "Permission denied"
if [ $? -eq 0 ]; then
    echo -e "[+] SSH Password Auth: PASÓ (Autenticación por contraseña desactivada)"
else
    echo -e "[-] SSH Password Auth: FALLÓ"
fi

echo -e "\n=== RESUMEN DE AUDITORÍA COMPLETADO ===\n"
EOF
