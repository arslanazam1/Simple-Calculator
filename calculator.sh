echo "================================"
echo "       SIMPLE CALCULATOR"
echo "================================"
while true
do
    echo
    echo "------ MAIN MENU ------"
    echo "1. Addition (+)"
    echo "2. Subtraction (-)"
    echo "3. Multiplication (*)"
    echo "4. Division (/)"
    echo "Q. Exit"
    read -p "Enter your choice: " choice
    if [ "$choice" = "Q" ] || [ "$choice" = "q" ]
    then
        echo "Thank you for using Calculator!"
        echo "Program Closed."
        break
    fi
    if [[ ! "$choice" =~ ^[1-4]$ ]]
    then
        echo "Invalid Choice! Try Again."
        continue
    fi
    read -p "Enter first number: " num1
    read -p "Enter second number: " num2
    if ! [[ "$num1" =~ ^-?[0-9]+$ ]] || ! [[ "$num2" =~ ^-?[0-9]+$ ]]
    then
        echo "Please enter valid whole numbers!"
        continue
    fi
    case $choice in
        1)
            result=$((num1 + num2))
            echo "Result = $result"
            ;;
        2)
            result=$((num1 - num2))
            echo "Result = $result"
            ;;
        3)
            result=$((num1 * num2))
            echo "Result = $result"
            ;;
        4)
            if [ "$num2" -eq 0 ]
            then
                echo "Error! Cannot divide by zero."
            else
                result=$(awk "BEGIN {printf \"%.2f\", $num1 / $num2}")
                echo "Result = $result"
            fi
            ;;
    esac

    echo "Calculation Completed!"

done
