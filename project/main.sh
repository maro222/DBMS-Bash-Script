#!/bin/bash

cd $HOME/project/DBMS

select var in "Create DB" "List DB" "Connect DB" "Drop DB" "Exit"
do
	case $var in
		"Create DB")
			read -p "Enter name of DB: " name
			keywords=("insert" "select" "delete" "drop" "list" "create" "connect" "update" "table" "order" "group" "where" "from" "join" "user")
			name_l=$(echo "$name" | tr '[:upper:]' '[:lower:]')
			keyword_found=0
			for i in "${keywords[@]}"; do
				if [[ "$name_l" == "$i" ]]; then
					keyword_found=1
					break
				fi
			done
			if [[ $keyword_found -eq 1 ]]; then
				echo "$name is reserved keyword"
			elif [[ -z "$name" ]]; then
				echo "name cannot be empty or just spaces."
				continue	
			elif [[ -d ./$name ]]; then
				echo "$name is already existed"
			elif [[ "$name" =~ [^a-zA-Z0-9_] ]]; then
  				echo "$name cannot contain special characters."
			elif [[ "$name" =~ \  ]]; then
				echo "$name cannot contain space"
			elif [[ "$name" =~ ^[0-9] ]]; then
				echo "$name cannot start with number"
			else
				mkdir $name
				echo "$name db is created successfully"
			fi
			;;

		"List DB")
			ls .
			;;

		"Drop DB")
			read -p "Enter name of DB: " name
			if [[ -z "$name" ]]; then
				echo "name cannot be empty or just spaces."
			elif [[ -d ./$name ]] ; then
				rm -r $name
				echo "$name DB is removed successfully"
			else
				echo "$name DB is already removed or not exist"
			fi
			;;

		"Connect DB")
			read -p "Enter name of DB to connect: " name
			if [[ -z "$name" ]]; then
				echo "name cannot be empty or just spaces."		  		
			elif [[ -d ./$name ]];then 
				cd $name
				echo "Connected to DB $name Successfully."
                
				# DDl and Dml operations
				select var in "Create Table in $name" "List Tables in $name" "Drop Table in $name" "Exit $name"
				do
					case $var in
						"Create Table in $name")
							# Get table name
							check_table=0
							while true; do
								read -p "Enter table name & if you want to leave enter 0 : " table_name
								if [[ "$table_name" == 0 ]]; then
									check_table=1
									break
								fi
								# check for empty
								if [[ -z "$table_name" ]]; then
									echo "name cannot be empty or just spaces."
									continue
								fi
								# check for existing table
								if [[ -f ./$table_name ]]; then
									echo "$table_name is already existed"
									continue
								fi
								# check for special characters
								if [[ "$table_name" =~ [^a-zA-Z0-9_] ]]; then
  									echo "$table_name cannot contain special characters."
    								continue
								fi
								# check for space
								if [[ "$table_name" =~ \  ]]; then
									echo "$table_name cannot contain space"
									continue
								fi
								# check for starting with number
								if [[ "$table_name" =~ ^[0-9] ]]; then
									echo "$table_name cannot start with number"
									continue
								fi
								# check for reserved  keywords
								keywords=("insert" "select" "delete" "drop" "list" "create" "connect" "update" "table" "order" "group" "where" "from" "join" "user")
								table_l=$(echo "$table_name" | tr '[:upper:]' '[:lower:]')
								keyword_found=0
								for i in "${keywords[@]}"; do
									if [[ "$table_l" == "$i" ]]; then
										echo "$table_name contains reserved keyword: $i"
										keyword_found=1
										break
									fi
								done
								if [[ $keyword_found -eq 1 ]]; then
									continue
								fi
								touch $table_name
								echo "$table_name table is created successfully"
								break
							done

							# leave table creation
							if [[ $check_table -eq 1 ]]; then
								continue
							fi

							# Get columns and it's types
							while true; do
								read -p "Enter number of columns :" num_col
								if ! [[ "$num_col" =~ ^[0-9]+$ ]] || [[ "$num_col" -lt 1 ]]; then
									echo "Only integer type accepted"
									continue
								fi
								declare -a columns=()
								declare -a col_types=()
								for (( i=0; i<$num_col; i++ )); do
									while true; do
										read -p "Enter column $((i+1)) name : " col_name
										# check for unique 
										exists=0
										for c in "${columns[@]}"; do
											if [[ "$c" == "$col_name" ]]; then
												exists=1
												break
											fi
										done
										if [[ $exists -eq 1 ]]; then
											echo "$col_name is already existed"
											continue
										fi
										# check for empty
										if [[ -z "$col_name" ]]; then
											echo "name cannot be empty or just spaces."
											continue
										fi
										# check for special characters
										if [[ "$col_name" =~ [^a-zA-Z0-9_] ]]; then
  											echo "$col_name cannot contain special characters."
											continue	
										fi
										# check for space	
										if [[ "$col_name" =~ \  ]]; then
											echo "$col_name cannot contain space"
											continue
										fi
										# check for starting with number
										if [[ "$col_name" =~ ^[0-9] ]]; then
											echo "$col_name cannot start with number"
											continue
										fi
										# check for reserved keywords
										keywords=("insert" "select" "delete" "drop" "connect" "update" "table" "order" "group" "where" "from" "join" "user" "create" "list")
										col_l=$(echo "$col_name" | tr '[:upper:]' '[:lower:]')
										keyword_found=0
										for k in "${keywords[@]}"; do
											if [[ "$col_l" == "$k" ]]; then
												echo "$col_name contains reserved keyword: $k"
												keyword_found=1
												break
											fi
										done
										if [[ $keyword_found -eq 1 ]]; then
											continue
										fi
										columns+=("$col_name")
										# Get column type
										while true; do
											read -p "Enter type of column ${columns[i]} (int/string/double/boolean) : " col_type
											if [[ "$col_type" != "int" && "$col_type" != "string" && "$col_type" != "double"  && "$col_type" != "boolean" ]]; then
												echo "int/string/double/boolean are the only accepted types"
												continue
											fi
											col_types+=("$col_type")
											break
										done
										break
									done
								done
								break
							done

							# Get primary key
							while true; do
								read -p "Enter primary key column name : " pk_col
								pk_exists=0
								for c in "${columns[@]}"; do
									if [[ "$c" == "$pk_col" ]]; then
										pk_exists=1
										break
									fi
								done
								if [[ $pk_exists -eq 0 ]]; then
									echo "$pk_col does not exist in columns"
									continue
								fi
								break
							done		

							# Save metadata
							meta_file="${table_name}.metadata"
							for (( i=0; i<$num_col; i++ )); do
								if [[ "${columns[i]}" == "$pk_col" ]]; then
									echo "${columns[i]}:${col_types[i]}:pk" >> $meta_file
								else
									echo "${columns[i]}:${col_types[i]}" >> $meta_file
								fi
							done

							;;

						"List Tables in $name")
							 for t in *; do
        						if [[ -f "$t" && "$t" != *.metadata ]]; then
            						echo "$t"
        						fi
    						done
							;;

						"Drop Table in $name")
							read -p "Enter table name to drop: " table_name
							if [[ -f ./$table_name ]]; then
								rm $table_name
								rm "${table_name}.metadata"
								echo "$table_name table is dropped successfully"
							else
								echo "$table_name table does not exist"
							fi
							;;

						"Exit $name")
							echo "leaving $name"
							sleep 1
							cd ..
							echo "1) Create DB"
							echo "2) List DB"
							echo "3) Connect DB"
							echo "4) Drop DB"
							echo "5) Exit"
							break
							;;

						*)
							echo "Enter valid option"
							;;
					esac
				done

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
			echo "Enter valid option"
			;;
	esac
done
