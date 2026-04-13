
#!/bin/bash
#Æuthor: Christian Carballo Ibañez
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

opt=0

while [ $opt -ne 10 ]
do

	echo "                               
	$blueColour
	 ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠻⠛⠋⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠹⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠛⠃⠀⠀⠀⣀⣀⣠⣤⣤⣤⣤⣤⣤⣤⣤⣤⣤⣤⣤⣤⣀⣀⡀⠀⠀⠈⠛⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠛⠉⠀⠀⠀⣤⣴⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⠀⠀⠀⠉⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⣀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣤⣄⠀⠀⠘⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠏⠀⠀⢠⣴⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⠀⠀⠀⠛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⠀⠀⠀⣠⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠃⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡄⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠉⠀⠀⢠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠉⠀⠀⢠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡄⠀⠈⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⢠⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠋⠀⠀⠀⣰⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⠀⣀⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠛⠀⠀⠀⠀⣘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠘⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⡿⠏⠀⠀⠀⠀⢀⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⠿⠃⠀⠀⠀⠀⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⢾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠉⠀⠀⣿⣿⣿⣿⣿⣿⡿⠏⠀⠀⠀⠀⣄⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣀⠀⠀⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⣿⣿⣿⣿⣿⣿⣿⠀⠀⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⣿⣿⣿⣟⠃⠀⠀⠀⠀⢰⣾⣿⣿⠛⠋⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣾⣿⣿⣿⣿⡿⠃⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠿⣿⠟⠀⠀⠀⠀⠀⢠⡟⠋⠀⠀⠀⠀⢀⣴⣿⣿⣿⡿⠋⠀⡉⠉⠙⠛⠛⠛⠿⠿⠿⠿⠟⠋⠀⢠⣿⣿⣿⣿⣿⡇⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣯⡄⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⠟⠋⠀⣠⣴⣿⣦⣄⣀⠀⠀⠀⠀⠀⠀⣀⢠⣤⣿⣿⣿⣿⣿⡿⠁⠀⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⡀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠈⠉⠉⠀⣀⣰⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⡿⠁⠀⣀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠂⠀⠀⢀⣶⣿⣷⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣀⡀⠀⠀⠀⠀⢠⣄⣀⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡆⠻⣿⣿⣿⣿⣿⠟⠋⠉⠛⠛⢿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣄⠀⠀⠀⠉⠉⠙⠛⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡄⠀⠛⢿⡟⠁⢀⣴⣾⣿⡀⠈⢿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣤⣴⡆⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣆⠀⠈⠀⢠⣾⣿⣿⣿⡿⠀⠸⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠁⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠁⠀⣶⣿⣿⣿⣿⠅⠀⠀⢀⣀⣤⠈⠻⣿⣿
	⣿⣿⠿⠛⠉⠉⣉⣉⡉⠈⠉⠛⠛⠻⠿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⣠⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⣠⣿⣿⣿⣿⠋⠀⠀⣰⣾⣿⣿⣷⡀⠸⣿
	⠋⣡⣴⣾⣿⡿⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠛⠉⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣸⣿⣿⣿⣿⡇⠀⣀⣼⣿⣿⣿⣿⣿⠀⠀⣽
	⣾⣿⣿⣿⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⠀⠀⠀⠀⠉⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠛⠛⠃⠐⠿⢿⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⠿⠋⠀⢀⣿
	⠈⠙⠛⠀⠀⠀⢠⣤⣶⡄⠀⠐⠀⠀⢀⣼⣾⣿⣿⠀⠀⠀⠘⠻⢿⣿⣿⣿⠿⠿⠿⢿⠟⠀⠀⠀⢀⣾⡿⠋⠉⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⣀⣀⣀⣀⣀⡀⠀⠻⣿⣿⣿⣿⣿⣿⠿⠋⠉⠀⠀⣴⣿⣿
	⣿⣷⣶⣤⣄⣉⠙⠛⠻⠿⠂⠀⠙⠀⠀⣿⣿⣿⡇⠀⠀⣠⣷⣦⣄⠙⠋⠀⣠⣤⣤⡀⠀⠀⠀⢀⣸⣿⣇⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡁⠀⢿⣿⣿⣿⣿⣿⣿⡀⠀⣿⣿⣿⣿⠿⠿⠀⠀⠀⠒⢿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣄⡁⠀⠀⠀⢀⡿⠛⠁⠀⠀⠉⠙⠻⢿⣧⠀⠀⠹⣿⣿⣿⣷⣄⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠀⠈⢿⣿⣿⣿⡿⠏⠁⢰⣿⣿⣿⠃⠀⢀⢾⡒⠀⠀⢸⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⡀⠀⠀⣀⣤⣿⣿⣿⣤⣀⠘⣿⣧⡀⠀⠀⠀⠛⠻⠿⠇⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣀⠀⠸⣿⡟⠃⠀⠀⢀⣼⣿⣿⣇⠀⠀⠸⠇⠀⠀⢠⠘⢿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠁⢀⣶⣿⣿⣿⣿⣿⣿⣿⡆⢀⣿⠛⠚⠒⠠⣀⣀⣀⣤⣤⡌⠉⠉⠉⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣿⣿⣿⣶⣾⣿⣿⣿⣿⣿⣆⠀⠀⠀⠀⡠⠔⠀⠈⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⣾⣿⣿⣿⣿⣿⣿⠛⠉⢸⣿⣿⣿⣿⣶⣆⠈⢿⣿⣿⣿⣿⣦⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠛⠉⢈⣿⣇⠀⠀⠀⠀⣼⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⢰⣿⣿⣿⣿⣿⣿⡇⠀⢠⣼⣿⣿⣿⣿⣿⡿⠀⢘⠻⠿⠿⡿⠁⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⢸⣿⣿⣿⣿⣿⣿⡇⣠⣿⣿⣿⣿⣿⣿⡟⠀⢀⣸⣿⣷⠀⢠⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣤⠘⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠁⢀⣼⣿⣿⣿⡇⢰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣀⡉⠙⠛⠹⢿⣿⣿⣿⣿⣿⣿⣿⣷⣴⣿⣿⣿⣿⡿⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⡀⠙⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣤⣄⡀⠈⠉⠉⠋⠉⠉⠉⢁⣀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
	⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣶⣷⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿

	$endColour
	"

	echo  "\t$redColour[1]$endColour$blueColour Escaneo SYN Silencioso.$endColour\n"
	echo  "\t$redColour[2]$endColour$blueColour Escaneo detección de versiones.$endColour\n"
	echo  "\t$redColour[3]$endColour$blueColour Escaneo avanzado de SO y servicios.$endColour\n"
	echo  "\t$redColour[4]$endColour$blueColour Escaneo rapido de puertos [100 puertos mas comunes].$endColour\n"
	echo  "\t$redColour[5]$endColour$blueColour Escaneo ignorando detección de ping [Evasion Firewall].$endColour\n"
	echo  "\t$redColour[6]$endColour$blueColour Escaneo UDP.$endColour\n"
	echo  "\t$redColour[7]$endColour$blueColour Escaneo de vulnerabilidades.$endColour\n"
	echo  "\t$redColour[8]$endColour$blueColour Escaneo avanzado con todos los scripts.$endColour\n"
	echo  "\t$redColour[9]$endColour$blueColour Escaneo con salida en todos los formatos.$endColour\n"
	echo  "\t$redColour[10]$endColour$blueColour Salir.$endColour\n"
	
	case $opt in
	1)
		read -p "$(echo "$blueColour Introduce la ip a escanear: $endColour")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -sS $targetip;;
			1)
				nmap -v -sS $targetip;;
			2)
				nmap -vv -sS $targetip;;
			3)
				nmap -vvv -sS $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		;;
	2)
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -sV $targetip;;
			1)
				nmap -v -sV $targetip;;
			2)
				nmap -vv -sV $targetip;;
			3)
				nmap -vvv -sV $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		;;
	3)
		
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -A $targetip;;
			1)
				nmap -v -A $targetip;;
			2)
				nmap -vv -A $targetip;;
			3)
				nmap -vvv -A $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		
		;;
	
	4)
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -F $targetip;;
			1)
				nmap -v -F $targetip;;
			2)
				nmap -vv -F $targetip;;
			3)
				nmap -vvv -F $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
	
	
		;;
	5)
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -Pn $targetip;;
			1)
				nmap -v -Pn $targetip;;
			2)
				nmap -vv -Pn $targetip;;
			3)
				nmap -vvv -Pn $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		;;
	6)
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -sU $targetip;;
			1)
				nmap -v -sU $targetip;;
			2)
				nmap -vv -sU $targetip;;
			3)
				nmap -vvv -sU $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		;;
	7)
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -p- --script=vuln $targetip;;
			1)
				nmap -p- -v --script=vuln $targetip;;
			2)
				nmap -p- -vv --script=vuln $targetip;;
			3)
				nmap -p- -vvv --script=vuln $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		;;
	8)
		
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -p- --script=default $targetip;;
			1)
				nmap -p- -v --script=default $targetip;;
			2)
				nmap -p-  -vv --script=default $targetip;;
			3)
				nmap -p- -vvv --script=default $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		
		
		
		;;
	9)
		fechaesc=$(date "+%d-%m__%H-%M")
		read -p "$(echo "$blueColour Introduce la ip a escanear: ")" targetip
		read -p "$(echo "$blueColour Nivel de verbose [0-3]: $endColour")" verbose	
		case $verbose in
			0)
				nmap -oA escaneo$fechaesc $targetip;;
			1)
				nmap -v -oA escaneo$fechaesc $targetip;;
			2)
				nmap -vv -oA escaneo$fechaesc $targetip;;
			3)
				nmap -vvv -oA escaneo$fechaesc $targetip;;
			*)
				echo -e "$redColour Error opcion incorrecta, solo se permite [0-3]";;
		esac
		;;

	esac
	
	read -p "$(echo "$redColour $USER@nmapswissknife => $endColour")" opt
	
done





