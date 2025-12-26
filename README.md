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

## ▶️ How to Run the Program

1.  **Give execute permission to the script:**
    ```bash
    chmod +x unimail.sh
    ```
2.  **Run the script:**
    ```bash
    ./unimail.sh
    ```
3.  **Usage:**
    Use the on-screen menu to register users, log in, and start messaging.

---

## 📂 File Structure

The system uses a hierarchical directory-based storage system. Each user has a unique directory created upon registration.

* **`users.txt`** – Stores all registered usernames.
* **`data/[username]/inbox.txt`** – Stores all messages received by the user.
* **`data/[username]/sent.txt`** – Stores a history of messages sent by the user.

---

## 🎯 Applications

* **Educational UNIX Labs:** Practical implementation of lab concepts.
* **Learning Bash Scripting:** Understanding automation and command-line logic.
* **File-Based Data Storage:** Demonstrates how to manage data without a SQL database.
* **UNIX Automation:** Showcases the power of shell scripts in managing system tasks.
* **Local Communication:** Small-scale messaging for users on the same UNIX system.

---

## 👩‍💻 Authors

| Name | Enrollment Number |
| :--- | :--- |
| **Pari Jindal** | 2401030147 |
| **Kopal Kashyap** | 2401030160 |
| **Malya Khajuria** | 2401030158 |

### 🏫 Course Details
**UNIX Programming Lab (PBL)** Jaypee Institute of Information Technology, Noida.
