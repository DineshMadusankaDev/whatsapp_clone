# WhatsApp Clone - Flutter UI 💬

A pixel-perfect UI clone of the WhatsApp messaging application built with **Flutter**. This project demonstrates advanced UI implementation, tab handling, and dynamic widget rendering.

## 🚀 Key Features

* ✅ **Tab Navigation:** Seamless switching between **Chats**, **Status**, and **Calls** using `TabController` and `TabBarView`.
* ✅ **Dynamic Floating Action Button (FAB):** The FAB icon changes dynamically (Message, Camera, Call) based on the active tab index.
* ✅ **Chat Interface:** Realistic chat screen with:
    * Sent/Received message bubbles with custom styling.
    * Background wallpaper implementation.
    * Auto-scrolling and input field design.
* ✅ **Status Updates UI:** distinct UI for "My Status" (Stack widget) and recent updates with circular borders.
* ✅ **Call History:** Visual indicators for Missed (Red), Outgoing (Green), and Incoming calls.
* ✅ **Custom Theme:** Uses the official WhatsApp color palette (`#075E54` and `#25D366`) for an authentic look.

## 🛠️ Tech Stack & Concepts

* **Framework:** Flutter (Dart)
* **Navigation:** `Navigator.push` for screen transitions.
* **State Management:** `setState` & `SingleTickerProviderStateMixin` (for Tab animation).
* **Widgets:** `ListView.builder`, `ListTile`, `Stack`, `Positioned`, `CircleAvatar`, `TextField`.

## 📸 Screenshots

<div align="center">
  <img src="https://github.com/user-attachments/assets/cc2d3d6e-719e-4056-bc0f-e9c0aac1cd7a" height="400" alt="Chat List" />
  <img src="https://github.com/user-attachments/assets/61b78d3f-593e-45a1-97cd-df2844dc49e8" height="400" alt="Chat Screen" />
  <img src="https://github.com/user-attachments/assets/bbba370a-3329-412f-b35f-728ec8080940" height="400" alt="Status Tab" />
</div>

## 📂 Project Structure

* **`main.dart`**: Entry point, Theme configuration, and Home Screen with Tab Controller.
* **`chat_screen.dart`**: Individual chat interface with message bubbles and input field.
* **`status_screen.dart`**: Status list UI with stacked icons.
* **`calls_screen.dart`**: Call history list with call type icons.

## 📸 How to Run

1.  Clone the repository:
    ```bash
    git clone [https://github.com/DineshMadusankaDev/whatsapp-flutter-clone.git](https://github.com/DineshMadusankaDev/whatsapp-flutter-clone.git)
    ```
    *(Note: Replace with your actual repo link)*
    
2.  Get dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the app:
    ```bash
    flutter run
    ```

---

## 👨‍💻 Author

**Dinesh Madusanka**
* Founder @ **Inflixt Global**
* **Fiverr:** [Hire Me on Fiverr](http://www.fiverr.com/s/R7ZK29l)
* **LinkedIn:** [Dinesh Madusanka](https://www.linkedin.com/in/dinesh-madusanka-dev)
* **GitHub:** [DineshMadusankaDev](https://github.com/DineshMadusankaDev)

---
*Created for educational purposes and portfolio demonstration.*