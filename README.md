# Server-Client QML Application

> A Qt/QML desktop application demonstrating a simultaneous C++ Server and Client architecture exposed to a modern QML frontend.

## 📖 Overview

**ServerClientQML** is a C++ and QML application that showcases how to integrate network programming (Client/Server architecture) directly into a Qt Quick user interface. The application initializes both a listening Server and a Client in the C++ backend and exposes them to the QML engine as context properties. This allows the UI to send and receive data in real-time.

## ✨ Features (Verified from source)

- **Dual-Role Architecture:** Runs both the Server (listener) and the Client within the same executable for easy testing and demonstration.
- **C++ to QML Integration:** Exposes `Client` and `Server` C++ objects directly to the QML interface using `engine.rootContext()->setContextProperty()`.
- **Automated Server Start:** The server automatically begins listening (`server.startListening()`) upon application launch before the UI is fully loaded.
- **Error Handling:** Includes a safety check (`engine.rootObjects().isEmpty()`) to ensure the QML file loaded successfully.
- **Clean Code Separation:** Networking logic is abstracted into `client.*` and `server.*`, keeping `main.cpp` clean and focused on setup.

## 🧱 Architecture

The project uses a unique architecture where the C++ backend acts as a bridge for both network endpoints:

| Layer | Components | Responsibility |
|-------|-----------|----------------|
| **Entry Point** | `main.cpp` | Initializes QML engine, creates Server & Client instances, starts the server, and injects both into QML. |
| **Backend (Server)** | `server.cpp`, `server.h` | Handles socket creation, listening for incoming connections, and receiving/sending data. |
| **Backend (Client)** | `client.cpp`, `client.h` | Handles connecting to the server and sending/receiving messages. |
| **Frontend (UI)** | `main.qml` | The user interface that interacts with the `client` and `server` context properties. |

> **Note:** Because both `client` and `server` are exposed to QML via `setContextProperty`, the QML layer can directly call C++ functions (using `Q_INVOKABLE` or properties) and react to C++ signals (for incoming messages). 

## 🛠️ Tech Stack

- **Language:** C++ & QML
- **UI Framework:** Qt Quick (Qt 5.x / Qt 6.x)
- **Networking:** C++ Sockets (Qt Network module implied by the server/client logic)
- **Build System:** qmake (`.pro`)

## 🚀 Getting Started

### Prerequisites
- Qt 5.15 or Qt 6.x (with Qt Quick and Qt Network modules)
- C++ Compiler (MSVC, MinGW, or GCC)

### Build & Run
```bash
# Clone the repository
git clone https://github.com/mokhtarizahra/ServerClientQML.git
cd ServerClientQML

# Build using qmake
qmake ServerClientQML.pro
make      # (or nmake / mingw32-make on Windows)

# Run the application
./ServerClientQML # or ServerClientQML.exe on Windows
📂 Project Structure
text
ServerClientQML/
├── main.cpp                 # Entry point, links C++ backend to QML
├── main.qml                 # Main QML user interface
├── ServerClientQML.pro      # qmake configuration
├── qml.qrc                  # QML resources
│
├── Server Logic/
│   ├── server.cpp           # Server socket implementation
│   └── server.h             # Server class definition
│
└── Client Logic/
    ├── client.cpp           # Client socket implementation
    └── client.h             # Client class definition
👤 Author
Zahra Mokhtari
GitHub: @mokhtarizahra

📄 License
This project is provided under the terms included in the LICENSE file.
