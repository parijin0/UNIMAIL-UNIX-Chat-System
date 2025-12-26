#!/bin/bash

# ===============================
#   UNIMAIL - Simple Chat System (Enhanced)
#   Clean, humanised, colourful
# ===============================

# -------- COLORS (Improvement #1) --------
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
RESET="\e[0m"

# -------- ASCII BANNER (Improvement #2) --------
banner() {
    echo -e "${CYAN}"
    echo " _   _ _   _ ___ __  __    _    ___ _     "
    echo "| | | | \\ | |_ _|  \\/  |  / \\  |_ _| |    "
    echo "| | | |  \\| || || |\\/| | / _ \\  | || |    "
    echo "| |_| | |\\  || || |  | |/ ___ \\ | || |___ "
    echo " \\___/|_| \\_|___|_|  |_/_/   \\_\\___|_____|"
    echo -e "${RESET}"
}

# -------- TIME SORT HELPER (Improvement #4) --------
sort_by_time() {
    sort -t '|' -k2
}

# -------- PRETTY CHAT UI (Improvement #6) --------
pretty_print_message() {
    local from="$1"
    local time="$2"
    local msg="$3"

    echo -e "💬 ${CYAN}From:${RESET} $from"
    echo -e "📅 ${YELLOW}Time:${RESET} $time"
    echo -e "📝 ${GREEN}Msg :${RESET} $msg"
    echo "---------------------------------"
}

# -------- SEARCH INBOX (Improvement #7) --------
search_messages() {
    clear
    banner
    echo -e "${CYAN}===== Search Inbox Messages =====${RESET}"
    read -p "Enter keyword: " key

    results=$(grep -i "$key" "$data_folder/$current_user/inbox.txt")

    if [[ -z "$results" ]]; then
        echo -e "${RED}No matching messages found.${RESET}"
    else
        echo "$results" | while IFS='|' read -r f t m; do
            pretty_print_message "$f" "$t" "$m"
        done
    fi

    wait_for_enter
}

# -------- REPLY FEATURE (Improvement #9) --------
reply_to_message() {
    clear
    banner
    echo -e "${CYAN}===== Reply to Inbox Message =====${RESET}"

    inbox_file="$data_folder/$current_user/inbox.txt"
    if [[ ! -s "$inbox_file" ]]; then
        echo -e "${RED}Inbox is empty.${RESET}"
        wait_for_enter
        return
    fi

    mapfile -t lines < <(sort_by_time < "$inbox_file")
    count=0

    for line in "${lines[@]}"; do
        IFS='|' read -r f t m <<< "$line"
        count=$((count+1))
        echo "$count) From: $f"
        echo "   Time: $t"
        echo "   Msg : $m"
        echo "---------------------------------"
    done

    echo "0) Cancel"
    read -p "Enter message number to reply: " num

    if [[ "$num" == "0" ]]; then
        wait_for_enter
        return
    fi

    if (( num < 1 || num > count )); then
        echo -e "${RED}Invalid choice.${RESET}"
        wait_for_enter
        return
    fi

    IFS='|' read -r sender _ _ <<< "${lines[$((num-1))]}"

    echo "Replying to: $sender"
    read -p "Enter reply: " reply

    if [[ -z "$reply" ]]; then
        echo -e "${RED}Reply cannot be empty.${RESET}"
        wait_for_enter
        return
    fi

    time_now=$(date "+%Y-%m-%d %H:%M")
    echo "$current_user|$time_now|$reply" >> "$data_folder/$sender/inbox.txt"
    echo "$sender|$time_now|$reply" >> "$data_folder/$current_user/sent.txt"

    echo -e "${GREEN}Reply sent!${RESET}"
    wait_for_enter
}

# -------- ORIGINAL LOGIC (NOT MODIFIED) --------

data_folder="data"
users_file="users.txt"
current_user=""

mkdir -p "$data_folder"
touch "$users_file"

wait_for_enter() {
    read -p "Press Enter to continue..."
}

user_exists() {
    local name="$1"
    grep -qx "$name" "$users_file"
}

create_user_files() {
    local name="$1"
    mkdir -p "$data_folder/$name"
    touch "$data_folder/$name/inbox.txt"
    touch "$data_folder/$name/sent.txt"
}

register_user() {
    clear
    banner
    echo "===== Register User ====="
    read -p "Enter new username: " name

    if [[ -z "$name" ]]; then
        echo -e "${RED}Username cannot be empty.${RESET}"
        wait_for_enter
        return
    fi

    if user_exists "$name"; then
        echo -e "${RED}User already exists.${RESET}"
        wait_for_enter
        return
    fi

    echo "$name" >> "$users_file"
    create_user_files "$name"

    echo -e "${GREEN}User '$name' registered successfully.${RESET}"
    wait_for_enter
}

login_user() {
    clear
    banner
    echo "===== Login ====="
    read -p "Enter username: " name

    if ! user_exists "$name"; then
        echo -e "${RED}User does not exist.${RESET}"
        wait_for_enter
        return
    fi

    current_user="$name"
    echo -e "${GREEN}Welcome, $current_user!${RESET}"
    wait_for_enter
    user_menu
}

send_message() {
    clear
    banner
    echo "===== Send Message ====="
    echo "Available users:"
    nl -w2 -s". " "$users_file"
    echo

    read -p "Enter receiver username: " receiver

    if ! user_exists "$receiver"; then
        echo -e "${RED}User does not exist.${RESET}"
        wait_for_enter
        return
    fi

    read -p "Enter your message: " message

    if [[ -z "$message" ]]; then
        echo -e "${RED}Message cannot be empty.${RESET}"
        wait_for_enter
        return
    fi

    time_now=$(date "+%Y-%m-%d %H:%M")
    echo "$current_user|$time_now|$message" >> "$data_folder/$receiver/inbox.txt"
    echo "$receiver|$time_now|$message" >> "$data_folder/$current_user/sent.txt"

    echo -e "${GREEN}Message sent!${RESET}"
    wait_for_enter
}

view_inbox() {
    clear
    banner
    echo "===== Inbox ($current_user) ====="

    inbox_file="$data_folder/$current_user/inbox.txt"

    if [[ ! -s "$inbox_file" ]]; then
        echo -e "${YELLOW}Inbox is empty.${RESET}"
        wait_for_enter
        return
    fi

    sort_by_time < "$inbox_file" | while IFS='|' read -r f t m; do
        pretty_print_message "$f" "$t" "$m"
    done

    wait_for_enter
}

view_sent() {
    clear
    banner
    echo "===== Sent Messages ($current_user) ====="

    sent_file="$data_folder/$current_user/sent.txt"

    if [[ ! -s "$sent_file" ]]; then
        echo -e "${YELLOW}No sent messages.${RESET}"
        wait_for_enter
        return
    fi

    count=0
    while IFS='|' read -r to time message; do
        count=$((count+1))
        echo "$count) To  : $to"
        echo "   Time: $time"
        echo "   Msg : $message"
        echo "---------------------------------"
    done < "$sent_file"

    wait_for_enter
}

delete_inbox_message() {
    clear
    banner
    echo "===== Delete One Message ($current_user) ====="

    inbox_file="$data_folder/$current_user/inbox.txt"

    if [[ ! -s "$inbox_file" ]]; then
        echo -e "${YELLOW}Inbox is empty.${RESET}"
        wait_for_enter
        return
    fi

    mapfile -t lines < <(sort_by_time < "$inbox_file")
    count=0

    for line in "${lines[@]}"; do
        IFS='|' read -r f t m <<< "$line"
        count=$((count+1))
        echo "$count) From: $f"
        echo "   Time: $t"
        echo "   Msg : $m"
        echo "---------------------------------"
    done

    echo "0) Cancel"
    read -p "Enter message number to delete: " choice

    if [[ "$choice" == "0" ]]; then
        wait_for_enter
        return
    fi

    temp_file="$inbox_file.tmp"
    line_no=0

    for line in "${lines[@]}"; do
        line_no=$((line_no + 1))
        if [[ "$line_no" -ne "$choice" ]]; then
            echo "$line" >> "$temp_file"
        fi
    done

    mv "$temp_file" "$inbox_file"
    echo -e "${GREEN}Message deleted.${RESET}"
    wait_for_enter
}

clear_inbox() {
    clear
    banner
    echo "===== Clear Inbox ====="
    read -p "Are you sure? (y/n): " ans
    if [[ "$ans" == "y" ]]; then
        > "$data_folder/$current_user/inbox.txt"
        echo -e "${GREEN}Inbox cleared.${RESET}"
    else
        echo "Cancelled."
    fi
    wait_for_enter
}

clear_sent() {
    clear
    banner
    echo "===== Clear Sent Messages ====="
    read -p "Are you sure? (y/n): " ans
    if [[ "$ans" == "y" ]]; then
        > "$data_folder/$current_user/sent.txt"
        echo -e "${GREEN}Sent messages cleared.${RESET}"
    else
        echo "Cancelled."
    fi
    wait_for_enter
}

user_menu() {
    while true; do
        clear
        banner
        echo "==============================="
        echo "  UNIMAIL - User Menu"
        echo "  Logged in as: $current_user"
        echo "==============================="
        echo "1. Send Message"
        echo "2. View Inbox"
        echo "3. View Sent"
        echo "4. Delete One Inbox Message"
        echo "5. Clear Inbox"
        echo "6. Clear Sent"
        echo "7. Search Inbox Messages"
        echo "8. Reply to a Message"
        echo "9. Logout"
        echo "==============================="
        read -p "Enter choice: " c

        case "$c" in
            1) send_message ;;
            2) view_inbox ;;
            3) view_sent ;;
            4) delete_inbox_message ;;
            5) clear_inbox ;;
            6) clear_sent ;;
            7) search_messages ;;
            8) reply_to_message ;;
            9) current_user=""; break ;;
            *) echo -e "${RED}Invalid choice.${RESET}"; wait_for_enter ;;
        esac
    done
}

main_menu() {
    while true; do
        clear
        banner
        echo "==============================="
        echo "        UNIMAIL SYSTEM"
        echo "==============================="
        echo "1. Login"
        echo "2. Register"
        echo "3. Exit"
        echo "==============================="
        read -p "Enter choice: " c

        case "$c" in
            1) login_user ;;
            2) register_user ;;
            3) echo "Goodbye!"; exit ;;
            *) echo -e "${RED}Invalid choice.${RESET}"; wait_for_enter ;;
        esac
    done
}

main_menu