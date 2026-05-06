# Discord Server Cloner

A powerful, high-speed Discord server cloning utility built with **Node.js**, **TypeScript**, and **discord.js-selfbot-v13**. This tool allows users to replicate server structures, including categories, channels, roles, and permissions, from one server to another.

## 🚀 Features

*   **Full Structure Replication**: Clones categories, text channels, and voice channels.
*   **Permission Syncing**: Replicates role permissions and channel-specific overrides.
*   **Role Management**: Clones roles with their specific colors and settings.
*   **Automated Setup**: Includes a Windows batch script (`.bat`) that automatically checks for Node.js, installs dependencies, and configures the environment.
*   **Template Generation**: Option to generate a server template after cloning[cite: 2].
*   **Multi-language Support**: Fully translated into English with a modular JSON system[cite: 2].

## 🛠 Prerequisites

Before running the cloner, ensure you have the following:

1.  **Node.js**: [Download and install Node.js](https://nodejs.org/) (LTS version recommended)[cite: 2].
2.  **Discord Token**: Your account token (use with caution and only on servers you own or have permission to manage)[cite: 2].
3.  **Permissions**: You must have the `Administrator` permission on the destination server[cite: 2].

## 📥 Installation & Usage

### Windows (Easiest Method)
1.  Download the repository files[cite: 2].
2.  Double-click the `setup.bat` file[cite: 2]. 
3.  The script will automatically check for Node.js, install necessary dependencies (`npm install`), install `tsx` globally if missing, and launch the application[cite: 2].

### Manual Installation
If you prefer the command line:
```bash
# Install dependencies
npm install

# Run the application
npx tsx .