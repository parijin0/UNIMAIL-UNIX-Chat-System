# UNIMAIL – UNIX Chat System (Bash Script)

UNIMAIL is a **menu-driven, file-based chat system** developed as part of the **UNIX Programming Lab (PBL)**. The project demonstrates how core UNIX concepts can be used to build a simple messaging system using **Bash scripting**.

---

## 📌 Project Objective

The aim of this project is to build a lightweight communication system that allows users to:
* **Register and Log in:** Secure access via simple user verification.
* **Messaging:** Send and receive messages in real-time.
* **Management:** View inbox/sent messages, reply to threads, and delete history.
* **Search:** Find specific messages using keyword-based searching.

All data is stored using **UNIX directories and text files**, eliminating the need for complex external databases.



---

## ✨ Features

* **User Management:** Simple registration and login flow.
* **History Tracking:** Organized inbox and sent message management.
* **Timestamps:** Automatically log the time for every message sent.
* **Powerful Search:** Keyword-based search powered by `grep`.
* **Interactive UI:** Colorful, menu-driven terminal interface with ASCII banners.
* **Cleanup Tools:** Options to delete individual messages or clear entire histories.

---

## 📚 UNIX Concepts Used

* **Bash Scripting:** The core logic and automation of the system.
* **File/Directory Handling:** Creating and managing user-specific data folders.
* **Text Processing:** Using tools like `grep` for searching and `sort` for organization.
* **I/O Redirection:** Directing message data into text files.
* **Modular Design:** Utilizing functions to keep the script organized and efficient.
* **ANSI Escape Codes:** Providing a visual experience through terminal colors.

---

## ▶️ How to Run

1.  **Give execute permission:**
    ```bash
    chmod +x unimail.sh
    ```
2.  **Run the script:**
    ```bash
    ./unimail.sh
    ```
3.  **Usage:** Follow the on-screen menu to register, log in, and start messaging.

---

## 📂 File Structure

```yaml
UNIMAIL/
│
├── unimail.sh           # Main Bash script
├── users.txt            # Database of registered usernames
└── data/                # Root directory for user data
    ├── user1/           
    │   ├── inbox.txt    # Received messages
    │   └── sent.txt     # Sent messages
    └── user2/           
        ├── inbox.txt
        └── sent.txt