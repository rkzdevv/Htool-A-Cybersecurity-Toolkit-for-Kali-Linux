#!/bin/bash

# ===== CONFIG =====
BLUE="\033[1;34m"
GREEN="\033[1;32m"
RED="\033[1;31m"
NC="\033[0m"

# ===== TOOLS =====
declare -A tools=(
    [1]="nmap"
    [2]="hydra"
    [3]="john"
    [4]="gobuster"
    [5]="aircrack-ng"
    [6]="nikto"
    [7]="nc"
    [8]="msfconsole"
    [9]="msfvenom"
    [10]="burpsuite"
    [11]="wireshark"
    [12]="sqlmap"
    [13]="sudo tcpdump"
    [14]="netexec"
)

# ===== INSTALL MAP =====
declare -A install_cmds=(
    [1]="nmap"
    [2]="hydra"
    [3]="john"
    [4]="gobuster"
    [5]="aircrack-ng"
    [6]="nikto"
    [7]="netcat"
    [8]="metasploit-framework"
    [9]="msfvenom"
    [10]="burpsuite"
    [11]="wireshark"
    [12]="sqlmap"
    [13]="tcpdump"
    [14]="netexec"
)

# ===== BANNER =====
banner() {
clear
echo -e "${BLUE}
                         @@@@@@@@@@@*                        
                      @@@@@@@@@@@@@@@@@@                     
                     @@@@@@@@@@@@@@@@@@@                     
                     @@@@@@@@@@@@@@@@@@@                     
                    @@@@@@@@@@@@@@@@@@@@@                    
                    @@@@@@@@@@@@@@@@@@@@@                    
                    @@@@@@@@@@@@@@@@@@@@@%                   
                   @@@@@@@@@@@@@@@@@@@@@@@                   
                      @@@@@@@@@@@@@@@@@.                     
         .@@@@@@@@@@*      @@@@@@@.     =@@@@@@@@@@:         
          @@@@@@@@@@@@@@@@         #@@@@@@@@@@@@@@@          
             @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@             
       =@@      :@@@@@@@@@@@@@@@@@@@@@@@@@@@*      @@+       
       @@@@===      @@@@@@@@@@@@@@@@@@@@@      ===@@@@       
         @@@=====     ===@@@@@@@@@@@+==.    =====@@@         
          %@@=====                         =====@@@          
            @@====   @@@             %@@   ====@@            
              @@===  @@@@@@@@@@@@@@@@@@@  ===%@              
               @@==   @@@@@@@@@@@@@@@@@   ==@@               
           @@@@@@@==  @@@@@@@@@@@@@@@@@  ==@@@@@@@           
          @@@@@@@@@@==  @@@@@@@@@@@@@  ==%@@@@@@@@@          
             @@@@@@@@===   @@@@@@@   ===@@@@@@@@             
                @@@@@@+===-  @@@  :===+@@@@@@                
                  .@@@@@====     ====@@@@@:                  
                     @@@@===     ===@@@@                     
                        @@@=     =@@@                        
                           @     @                           

            ██╗  ██╗████████╗ ██████╗  ██████╗ ██╗     
            ██║  ██║╚══██╔══╝██╔═══██╗██╔═══██╗██║     
            ███████║   ██║   ██║   ██║██║   ██║██║     
            ██╔══██║   ██║   ██║   ██║██║   ██║██║     
            ██║  ██║   ██║   ╚██████╔╝╚██████╔╝███████╗
            ╚═╝  ╚═╝   ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝

                    htool v0x05
${NC}"
echo ""
}

# ===== HELP =====
show_help() {
echo -e "${GREEN}Available tools:${NC}"
echo " 1  - nmap"
echo " 2  - hydra"
echo " 3  - john"
echo " 4  - gobuster"
echo " 5  - aircrack-ng"
echo " 6  - nikto"
echo " 7  - netcat"
echo " 8  - metasploit"
echo " 9  - msfvenom"
echo "10  - burpsuite"
echo "11  - wireshark"
echo "12  - sqlmap"
echo "13  - tcpdump"
echo "14  - netexec"
echo ""
echo "Commands:"
echo " <id> open [args]"
echo " install <id>"
echo " --help"
echo " exit"
}

# ===== INSTALL =====
install_tool() {
pkg="${install_cmds[$1]}"

if [[ -z "$pkg" ]]; then
    echo -e "${RED}Invalid ID${NC}"
    return
fi

if command -v "$pkg" >/dev/null 2>&1; then
    echo -e "${GREEN}$pkg already installed${NC}"
else
    echo -e "${BLUE}Installing $pkg...${NC}"
    sudo apt update && sudo apt install -y "$pkg"
fi
}

# ===== RUN =====
run_tool() {
cmd="${tools[$1]}"
shift

if [[ -z "$cmd" ]]; then
    echo -e "${RED}Invalid ID${NC}"
    return
fi

base=$(echo "$cmd" | awk '{print $NF}')

if ! command -v "$base" >/dev/null 2>&1; then
    echo -e "${RED}$base not installed${NC}"
    return
fi

echo -e "${GREEN}[+] Running $cmd${NC}"
$cmd "$@"
}

# ===== START =====
banner
echo -e "${GREEN}Type --help to start${NC}"

# ===== LOOP =====
while true; do
read -rp "htool> " -a input

case "${input[0]}" in

--help)
show_help
;;

install)
install_tool "${input[1]}"
;;

exit)
echo "Bye"
break
;;

*)
if [[ "${input[1]}" == "open" ]]; then
run_tool "${input[0]}" "${input[@]:2}"
else
echo -e "${RED}Invalid command${NC}"
fi
;;

esac
done
