# FlowForge

FlowForge is a customizable Linux automation and workflow tool built with Bash and rofi, designed around Unix philosophy and modular task management.

## Features

* Dynamic mode and sub-mode system
* Interactive rofi-based interface
* Modular workflow structure
* Custom command execution
* Lightweight and minimal
* Bash-based automation
* Easy to extend and customize

## Project Structure

```bash
FlowForge/
├── Modes/
│   ├── modes.txt
│   ├── Personal/
│   │   ├── Personal.txt
│   │   └── Browser.sh
│   └── Work/
│       ├── Work.txt
│       └── Terminal.sh
├── flowforge.sh
└── README.md
```

## Requirements

* Bash
* rofi

## Installation

Clone the repository:

```bash
git clone https://github.com/yourusername/FlowForge.git
cd FlowForge
```

Make the script executable:

```bash
chmod +x flowforge.sh
```

Run the tool:

```bash
./flowforge.sh
```

## Philosophy

FlowForge follows the Unix philosophy:

* Minimal
* Modular
* Scriptable
* User customizable

The goal is to provide a flexible workflow environment where users can build and manage their own automation flows using simple shell scripts.

## Future Plans

* Logging system
* Plugin support
* Profiles and isolated modes
* YAML/JSON configuration
* Notifications
* Workflow validation
* Search and tagging system

## License

MIT License
