#! /bin/bash

Verde='\e[1;32m'
Rojo='\e[31m'
nada='\e[0m'

#Autora: Danie Saturnovic.

#inyectar banner

mostrar_banner() {
echo -e "${Verde}"
cat << 'EOF'
░█▀█░█░█░█▀▄░▀█▀░▀█▀░█▀█░█▀▄░░░█▀▀░▀█▀░█▀▀░▀█▀░█▀▀░█▄█░█▀█
░█▀█░█░█░█░█░░█░░░█░░█▀█░█▀▄░░░▀▀█░░█░░▀▀█░░█░░█▀▀░█░█░█▀█
░▀░▀░▀▀▀░▀▀░░▀▀▀░░▀░░▀░▀░▀░▀░░░▀▀▀░▀▀▀░▀▀▀░░▀░░▀▀▀░▀░▀░▀░▀
EOF
echo -e "$nada"
}

#funcion
escanear() {
IP="127.0.0.1"
puertos=(21 22 4444 3306 8000 445 443 135)

for puertos in "${puertos[@]}"; do

if timeout 1 bash -c "</dev/tcp/$IP/$puertos" 2>/dev/null; then
	echo "Puerto $puerto abierto[+]..."
else
	echo "Puerto $puerto cerrado[-]..."
fi
done
echo -e "\e[32m Cantidad de puertos Escaneados ${#puertos[@]} ${nada}"

}

#funcion para buscar binarios

buscar_suid() {
echo -e "\e[33m Buscando archivos con permiso SUID(4000) en el sistema..."
sleep 1

find / -perm -4000 -type f 2>/dev/null

echo -e "\e[32m busqueda SUID finalizada...${Nada}"

}

while true; do
mostrar_banner
echo -e "${Verde}==========================================================${nada}"
echo -e "\e[36m                           Opciones"
echo -e "${Verde}==========================================================${nada}"
echo -e "\e[33m 1. Escanear Puertos del servidor Actual."
echo -e "\e[33m 2. Buscar Archivos con permisos SUID."
echo -e "\e[33m 3. Salir"

read -rp "Elige la accion que deseas ejecutar:[1-3] " opc

case $opc in

	1) 
	    escanear
		;;
	2)  buscar_suid
		;;
	3)
		echo -e "${Verde} Saliendo del Sistema ${nada}"
		break
		;;
		*) 
		echo -e "\e[31m Opcion Invalida"
	esac

#pausa para poder leer el resultado antes de mostrar el menu
echo ""
read -rp "Presion Enter para volver al menu..."
done

