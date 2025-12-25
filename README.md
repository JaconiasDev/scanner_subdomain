
## Pre-Requisitos Pra execusao do script

```
# Arch Linux 
sudo pacman -S hping3 iputils

# Debian/Ubuntu
sudo apt install hping3 iputils-ping

# Verifica se ele estar  instalado
which hping3 ping
```

## Instalacao 🚀 
```
# Downlaod do Repositorio
git clone [text](https://github.com/JaconiasDev/scanner_subdomain.git)

# entre no repositorio
cd scanner_subdomain

# Permissao de execusao ao Script
chmod +x scan_parsing_html.sh

# (opcional) pode salvar o script nos binario do seu Sistema
mv  scan_parsing_html.sh /usr/local/bin/scanweb
```

## Modo de Uso 
```
# modo de Uso do Script

./scan_parsing_html.sh <dominio>

./scan_parsing_html.sh <test.com.br>

```

## Funcionalidades
* Scanner No site Pra Localizar Subdominios
* Localiza Subdominios
* Resolve os Dominios em endereco IP 

## Exemplo de Saida 
```
╔═════════════════════════════════════════════════════════════╗
║    -------------- RESOLVENDO SUBDOMINIOS------------------- ║
╚═════════════════════════════════════════════════════════════╝

[+] - ╔═[ 127.0.0.1:8080 ]
[+] - ╚════( resolvido para )  ═> [ NAO RESOLVIDO ] 

[+] - ╔═[subdominio.dominio.com.br ]
[+] - ╚════( resolvido para ) ═> [ 224.123.5.78 ] 

[+] - ╔═[subdominio.dominio.com.br ]
[+] - ╚════( resolvido para ) ═> [ 224.123.5.78 ] 

```
## ⚠️ avisos 
> Esse script é Didatico apenas - Resolucao Desafio (***DESEC***),
> Autoria : **Noob_x64** 