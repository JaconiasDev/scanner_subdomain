#!/bin/bash 

# Resolucao de exercicio de aula da DESEC modulp de bash
# Esse exercicio tem como objetivo criar um script onde analisaremos um site / dominio e extrairemos dominios  presentes no mesmo
# Esse script e de AUTORIA de NOOb_x64 e foi desenvolvido com conhecimos tecnicos Basicos

# cores que usaremos pra personalizar o script
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
PURPLE='\033[0;35m'
NC='\033[0m' #  sem cor

if [ "$1" == "" ]
 then
    echo -e "${CYAN}╔════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   script de autoria de NOOb_X64    ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════╝${NC}"
    echo -e "${YELLOW}Modo de Uso (exemplo): $0 192.168.0 80${NC}"
    echo -e "${YELLOW}Modo de Uso: <REDE> <PORTA>${NC}"
    exit 1
fi
echo ""
echo -e "${RED}╔═════════════════════════════════════════════════════════════╗${NC}"
echo -e "${RED}║                                                             ║${NC}"
echo -e "${RED}║ ╔═════════════ {html parsing execution} ════════════════    ║${NC}"
echo -e "${RED}║ ║                                                           ║${NC}"
echo -e "${RED}║ ╚══(Noob_x64)$-[GITHUB]: https://github.com/JaconiasDev     ║${NC}"
echo -e "${RED}║                                                             ║${NC}"
echo -e "${RED}║            .--.                   .---.                     ║${NC}"
echo -e "${RED}║        .---|__|           .-.     |~~~|                     ║${NC}"
echo -e "${RED}║     .--|===|--|_          |_|     |~~~|--.                  ║${NC}"
echo -e "${RED}║     |  |===|  |'\     .---!~|  .--|   |--|                  ║${NC}"
echo -e "${RED}║     |%%|   |  |.'\    |===| |--|%%|   |  |                  ║${NC}"
echo -e "${RED}║     |%%|   |  |\.'\   |   | |__|  |   |  |                  ║${NC}"
echo -e "${RED}║     |  |   |  | \  \  |===| |==|  |   |  |                  ║${NC}"
echo -e "${RED}║     |  |   |__|  \.'\ |   |_|__|  |~~~|__|                  ║${NC}"
echo -e "${RED}║     |  |===|--|   \.'\|===|~|--|%%|~~~|--|                  ║${NC}"
echo -e "${RED}║     ^--^---'--^    \`-'\`---^-^--^--^---'--'                  ║${NC}"
echo -e "${RED}║                                                             ║${NC}"
echo -e "${RED}╚═════════════════════════════════════════════════════════════╝${NC}"
echo -e ""
sleep 0.5 # pausa de meio segundo
echo -e "${GREEN}[+]${NC} - ${YELLOW}Iniciando o Download do Site ...${NC}"
wget -O site.txt $1 2>/dev/null
echo ""
echo -e "${GREEN}[+]${NC} - ${YELLOW}Conteudo do site salvo... ${NC}"
echo ""
echo ""
echo -e "${RED}╔═════════════════════════════════════════════════════════════╗${NC}"
echo -e "${RED}║    ---------- INICIANDO A PROCURA POR DOMINIOS ------------ ║${NC}"
echo -e "${RED}╚═════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}[+]${NC} - ${YELLOW}Procurano Subdominios... ${NC}"
echo ""
sleep 0.5  # pausa de meio segundo

     cat site.txt | grep -Po 'href="\Khttps?://[^/"]+' | sed 's|https?://||' | sed 's/https:\/\///' | sed 's/http:\/\///' > Lista_dominios.txt
	 number_dom="$(wc -l Lista_dominios.txt | awk '{print $1}')"
     echo -e "${GREEN}[+]${NC} - ${YELLOW}Foram encontrados [ $number_dom ] Subdominios ... ${NC}" 
	 echo ""
	 echo -e "${RED}╔═════════════════════════════════════════════════════════════╗${NC}"
     echo -e "${RED}║    -------------- DOMINIOS ENCONTRADOS -------------------- ║${NC}"
     echo -e "${RED}╚═════════════════════════════════════════════════════════════╝${NC}"
     echo ""
sleep 0.5 # pausa de meio segundo
     if [ -s Lista_dominios.txt ];
       then
        contador=1
         for dominios in $(cat Lista_dominios.txt); do
           echo -e "${GREEN}[+]${NC} - ${YELLOW}$contador - $dominios  ${NC}"
		   ((contador+=1));
         done
     else
         echo -e "${RED}[-]${NC} - ${YELLOW}Nenhum Subdominio Foi encontrado...${NC}"
         echo -e "${RED}[-]${NC} - ${YELLOW}Verifique se o arquivo [ Lista_dominios.txt ] possui algum Dominio ${NC}"
         echo -e "${RED}[-]${NC} - ${YELLOW}Verifique se Voce escreveu o nome Corretamente ${NC}"
         echo ""
         exit 1
     fi
sleep 1 # pausa de 1 segundo (efeito visual)
	  echo ""
      echo -e "${RED}╔═════════════════════════════════════════════════════════════╗${NC}"
      echo -e "${RED}║    -------------- RESOLVENDO SUBDOMINIOS------------------- ║${NC}"
      echo -e "${RED}╚═════════════════════════════════════════════════════════════╝${NC}"
	  echo ""

	  for hosts_resolvidos in $(cat Lista_dominios.txt); do
	      ip_dominio=$(host $hosts_resolvidos | grep "has address" | awk '{print $4}' | grep "."  || echo "NAO RESOLVIDO");

          if [  "$ip_dominio" != "NAO RESOLVIDO"  ];
		     then
			   echo -e "${GREEN}[+]${NC} - ${YELLOW}╔═[ $hosts_resolvidos ]${NC}"
			   echo -e "${GREEN}[+]${NC} - ${YELLOW}╚════${GREEN}( resolvido para )${NC} ═> ${RED}[ $ip_dominio ]${NC} ${NC}"
			   echo " - DOMINIO [ $hosts_resolvidos ]   IP - [ $ip_dominio ]" >>  IPs_Resolvidos.txt  # salva os enderecos resolvidos
			   echo ""
          else
		       echo -e "${GREEN}[+]${NC} - ${YELLOW}╔═[ $hosts_resolvidos ]${NC}"
		       echo -e "${GREEN}[+]${NC} - ${YELLOW}╚════${GREEN}( resolvido para ) ${NC} ═> ${GREEN}[ $ip_dominio ]${NC} ${NC}"
			   echo ""
          fi
      done
echo ""
echo -e "${GREEN}[+]${NC} - ${YELLOW} Dominios com enderecos Foram Salvos no Arquivo [ IPs_Resolvidos.txt ] ${NC}"
echo ""
















