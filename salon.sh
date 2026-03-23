#! /bin/bash

echo -e "\n~~~~~ MY SALON ~~~~~\n"
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"
SERVICES=$($PSQL "SELECT service_id, name FROM services")
MENU=$(echo "$SERVICES" | sed -E \
    -e 's/^[[:space:]]*//' \
    -e 's/([0-9]+) \| (.*)/\1) \2/')
#---Functions---

DISPLAY_MENU() {
echo -e "$MENU\n6) Exit"
}

#----Program Logic----
 
DISPLAY_MENU
read SERVICE_ID_SELECTED 

SALON_SERVICE(){
  echo "You Selected $1."
  echo "What's your phone number?"
  read CUSTOMER_PHONE
  
  #Check if customer exists
  CUSTOMER=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  if [[ -z  $CUSTOMER ]]
  then
  echo -e "I don't have a record for that phone number, what's your name?"

  read CUSTOMER_NAME
  NAME_ENTRY=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
  fi

  echo "What time would you like your cut, $CUSTOMER_NAME"

  read SERVICE_TIME
  TIME_ENTRY=$($PSQL "INSERT INTO appointments(time) VALUES('$SERVICE_TIME')")
  echo "I have put you down for a cut at $SERVICE_TIME, $CUSTOMER_NAME."
}

case $SERVICE_ID_SELECTED in
  1) SALON_SERVICE "cut" ;;
  2) SALON_SERVICE "color" ;;
  3) SALON_SERVICE "perm" ;;
  4) SALON_SERVICE "style" ;;
  5) SALON_SERVICE "trim" ;;
  6) echo "Have a Nice Day!" ;;
  *) echo "I could not find that service. What would you like today?";DISPLAY_MENU ;;
  esac