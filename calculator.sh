#!/bin/bash

# Interactive Bash Calculator with Menu

echo "Welcome to the Bash Mini Calculator!"

# Function to validate integer input
validate_number() {
    if ! [[ $1 =~ ^-?[0-9]+$ ]]; then
        echo "Error: Please enter a valid integer."
        exit 1
    fi
}

# Read first number
echo "Enter the first number:"
read num1
validate_number "$num1"

# Read second number
echo "Enter the second number:"
read num2
validate_number "$num2"

# Display menu
echo "Select operation:"
echo "1) Addition"
echo "2) Subtraction"
echo "3) Multiplication"
echo "4) Division"
echo "5) Modulus"
echo "6) Power"

read choice

case $choice in
    1)
        result=$((num1 + num2))
        echo "Result: $num1 + $num2 = $result"
        ;;
    2)
        result=$((num1 - num2))
        echo "Result: $num1 - $num2 = $result"
        ;;
    3)
        result=$((num1 * num2))
        echo "Result: $num1 * $num2 = $result"
        ;;
    4)
        if [ $num2 -ne 0 ]; then
            result=$((num1 / num2))
            echo "Result: $num1 / $num2 = $result"
        else
            echo "Error: Division by zero is not allowed."
        fi
        ;;
    5)
        if [ $num2 -ne 0 ]; then
            result=$((num1 % num2))
            echo "Result: $num1 % $num2 = $result"
        else
            echo "Error: Modulus by zero is not allowed."
        fi
        ;;
    6)
        result=$((num1 ** num2))
        echo "Result: $num1 ^ $num2 = $result"
        ;;
    *)
        echo "Invalid choice! Please select 1-6."
        ;;
esac

