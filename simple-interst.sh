#!/bin/bash

# Simple Interest Calculator
# Developed by Muhammad Sinan

echo "================================"
echo "    SIMPLE INTEREST CALCULATOR"
echo "================================"

# Get Principal Amount
read -p "Enter Principal Amount: " principal

# Get Rate of Interest
read -p "Enter Rate of Interest (%): " rate

# Get Time Period
read -p "Enter Time Period (Years): " time

# Validate input
if ! [[ "$principal" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ "$rate" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ "$time" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! awk -v p="$principal" -v r="$rate" -v t="$time" 
   'BEGIN {exit !(p > 0 && r >= 0 && t >= 0)}'
then
    echo "Error: Please enter valid positive values."
    exit 1
fi

# Calculate Simple Interest
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 
'BEGIN {printf "%.2f", (p * r * t) / 100}')

# Calculate Total Amount
total=$(awk -v p="$principal" -v i="$interest" 
'BEGIN {printf "%.2f", p + i}')

# Display Results
echo "================================"
echo "         CALCULATION RESULT"
echo "================================"

echo "Principal Amount: $principal"
echo "Interest Rate: $rate%"
echo "Time Period: $time Years"
echo "Simple Interest: $interest"
echo "Total Amount: $total"

echo "================================"
echo "Thank you for using calculator!"
