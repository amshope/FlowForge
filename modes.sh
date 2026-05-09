#!/bin/bash

# this val for files & dir 
mode_dir_path="$HOME/bin/Modes"
mode_file_path="$HOME/bin/Modes/modes.txt"
# here we chack the file & dir exist or no
[ -d ${mode_dir_path} ] || mkdir ${mode_dir_path}
[ -e ${mode_file_path} ] || touch ${mode_file_path} 
# here we write "AddNewModes" if it exist dont write 
grep -qx "AddNewModes" ${mode_file_path} || echo "AddNewModes" >> ${mode_file_path}
# we defind the var of modes
modes=$(cat ${mode_file_path})

while true ;
do 
	modes_opt=$(rofi -dmenu -i -l20 -p "Chose your Modes:-" <<< "${modes}" )
	if [ "${modes_opt}" = "AddNewModes" ] 
	then 
		new_mode=$(rofi -dmenu -p "Enter your New Modes :- ")
		new_sub_mode=$(rofi -dmenu -p "Enter your New sub Mode for ${new_mode} :-")
		new_comm_mode=$(rofi -dmenu -p "Enter your commands for ${new_sub_mode} :-")
		echo ${new_mode} >> ${mode_file_path}
		modes=$(cat ${mode_file_path})
		mkdir "${mode_dir_path}/${new_mode}"
		touch "${mode_dir_path}/${new_mode}/${new_mode}.txt"
		grep -qx "AddNewSubMode" "${mode_dir_path}/${new_mode}/${new_mode}.txt" || echo "AddNewSubMode" >> "${mode_dir_path}/${new_mode}/${new_mode}.txt"
		echo "${new_sub_mode}" >> "${mode_dir_path}/${new_mode}/${new_mode}.txt"
		touch "${mode_dir_path}/${new_mode}/${new_sub_mode}.sh"
		chmod u+x "${mode_dir_path}/${new_mode}/${new_sub_mode}.sh"
		echo ${new_comm_mode} >> "${mode_dir_path}/${new_mode}/${new_sub_mode}.sh"	
	elif grep -qx ${modes_opt} ${mode_file_path};
	then
		sub_opt=$(cat "${mode_dir_path}/${modes_opt}/${modes_opt}.txt")
		sub_mode_opt=$(rofi -dmenu -i -l 5 -p "Chose your sub_mode :- " <<< "${sub_opt}")	
		if [ "${sub_mode_opt}" == "AddNewSubMode" ]
		then
			new_sub_mode=$(rofi -dmenu -p "Pls Enter Your New Sub of ${modes_opt} :-" )
			new_comm_mode=$(rofi -dmenu -p "Enter your commands for ${new_sub_mode} :-")
			echo ${new_sub_mode} >> "${mode_dir_path}/${modes_opt}/${modes_opt}.txt" 
			sub_opt=$(cat "${mode_dir_path}/${modes_opt}/${modes_opt}.txt")
			touch "${mode_dir_path}/${modes_opt}/${new_sub_mode}.sh"
			chmod u+x "${mode_dir_path}/${modes_opt}/${new_sub_mode}.sh"
			echo ${new_comm_mode} >> "${mode_dir_path}/${modes_opt}/${new_sub_mode}.sh"	
		elif grep -qx  ${sub_mode_opt} "${mode_dir_path}/${modes_opt}/${modes_opt}.txt" ;
		then  
			com=$(echo -e "AddCommand\nExcuit" | rofi -dmenu -p "What you whant :-")
			case $com in
				AddCommand)
					new_comm_mode=$(rofi -dmenu -p "Enter your commands for ${new_sub_mode} :-")
					echo ${new_comm_mode} >> "${mode_dir_path}/${modes_opt}/${new_sub_mode}.sh"	
				;;
				Excuit)
         				bash "${mode_dir_path}/${modes_opt}/${sub_mode_opt}.sh"
	                		break
				;;
				*)
                			echo "select your option again..!"
			esac
        	else
            		echo "select your option again..!"
       		fi
	else 
		echo "select your option again..!"
	fi	

done
