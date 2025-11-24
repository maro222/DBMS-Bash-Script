#! /bin/usr/bash

cd $HOME/project/DBMS
#pwd


   select var in "Create DB" "List DB" "Connect DB" "Drop DB" "Exit"
   do
	#logic
	case $var in
		"Create DB")
			read -p "Enter name of DB: " name
			
			if [[ -d ./$name ]]
			then
				echo $name is already existed
			else
				mkdir $name
				echo $name db is created successfully
			fi
			;;


		"List DB")
			ls .
			;;

		"Drop DB")
			read -p "Enter name of DB: " name

			if [[ -d ./$name ]]
			then
				rm -r $name
				echo $name DB is removed successfully
			else
				echo $name DB is already removed or not existed
			fi
			;;
		
		
		"Connect DB")

			read -p "Enter name of DB to connect: " name
			if [[ -d ./$name  ]]
			then
				cd $name
				echo "Connected to DB $name Successfully."
				####logic to go from here


			else
				echo "DB does not exist, Try again."
			fi

			;;
		"Exit")
			echo "Bye Bye"
			sleep 1
			cd $HOME/project
			break
			;;
		*)
			"Enter valid option"
			;;

	esac
   done
