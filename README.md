# Audit-Tool (Bash System & Network Auditor)

Herramienta ligera de administración y auditoría básica de seguridad desarrollada en **Bash puro** para sistemas Linux. Permite inspeccionar puertos locales sin depender de herramientas externas y detectar binarios con permisos especiales en el sistema.

---

## Características principales

* **Escaneo nativo de puertos:** Utiliza los descriptores de red de Bash (`/dev/tcp`) junto con `timeout` para verificar puertos críticos abiertos o cerrados en el host local (`127.0.0.1`), sin necesidad de tener `nmap` o `netcat` instalados.
* **Auditoría de binarios SUID:** Escanea el sistema de archivos en busca de ejecutables con el bit **SUID (`4000`)** activo, filtrando errores de permisos denegados para una salida limpia.
* **Interfaz interactiva en terminal:** Menú cíclico (`while true` y `case`) con banner ASCII integrado y código de colores ANSI para facilitar la lectura de resultados.
* **Cero dependencias externas:** Funciona directamente sobre cualquier entorno Linux estándar con Bash.

---

## Requisitos

* Sistema operativo basado en **Linux** (probado en Debian/Ubuntu).
* Intérprete **Bash** (`v4.0` o superior).
* Utilidades estándar del sistema (`coreutils`, `findutils`).

---

## Instalación y uso

1. **Clona este repositorio:**
   ```bash
   git clone https://github.com
   cd tu-repositorio
   ```

2. **Otorga permisos de ejecución al script:**
   ```bash
   chmod +x audit_tool.sh
   ```

3. **Ejecuta la herramienta:**
   ```bash
   ./audit_tool.sh
   ```
   *(Nota: Para que la búsqueda de archivos SUID inspeccione todo el sistema sin restricciones, se recomienda ejecutarlo con privilegios de administrador mediante `sudo ./audit_tool.sh`).*

---

## Vista previa del menú

```text
┏━┓╻ ╻╺┳┓╻╺┳╸   ╺┳╸┏━┓┏━┓╻  
┣━┫┃ ┃ ┃┃┃ ┃     ┃ ┃ ┃┃ ┃┃  
╹ ╹┗━┛╺┻┛╹ ╹     ╹ ┗━┛┗━┛┗━╸

 1. Escanear Puertos del servidor Actual.
 2. Buscar Archivos con permisos SUID.
 3. Salir

Elige una opción [1-3]:
```

---

## Personalización

Puedes modificar fácilmente la lista de puertos a auditar editando el arreglo `puertos` dentro de la función `escanear_puertos()` en el código fuente:

```bash
local puertos=(21 22 4444 3306 8000 445 443 135)
```

---

## Aviso legal

Esta herramienta ha sido creada únicamente con fines educativos, de administración de sistemas y auditoría preventiva en entornos propios o autorizados.

---

## Autora

* **Danie Saturnovic** - *Desarrollo y mantenimiento*
