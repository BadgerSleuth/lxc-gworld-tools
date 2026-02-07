#  LXC G-World Tools

## Language / Langue / Idioma

* [🇬🇧 English](#english)
* [🇫🇷 Français](#français)
* [🇪🇸 Español](#español)

---

## English

### Overview

LXC G-World Tools is a lightweight, local-first toolbox designed to simplify daily LXC container management on Linux workstations.

This project is **not** a platform, **not** a framework, and **not** a cloud abstraction. It is a pragmatic set of Bash scripts for administrators and developers who value control, clarity, and simplicity.

---

### Philosophy

* Local-first, no external services
* Bash scripts over black boxes
* Human-readable before clever
* Minimal dependencies
* Predictable behavior over feature creep

---

### Design Principles

* One script = one responsibility
* Single entry point: `lxc`
* Explicit actions only
* Fail fast, no silent behavior

---

### Features

* **mklxc**: Create and start a new Ubuntu 22.04 container
* **lxc-go**: Enter the last active container or a specified one
* **lxc-list**: List containers and their IP addresses
* **lxc-ssh**: Install and configure SSH access
* **lxc-stop / lxc-rm**: Stop or remove containers
* **Persistent memory**: last active container stored locally

---

### Requirements

* Linux system
* LXC / LXD installed
* Bash shell

---

### Installation

```bash
git clone https://github.com/<your-account>/lxc-gworld-tools.git
cd lxc-gworld-tools
./install.sh
source ~/.bashrc
```

---

### CLI Overview

```text
lxc mklxc [name]      Create and start a new container
lxc lxc-start [name]  Start an existing container
lxc lxc-stop [name]   Stop a container
lxc lxc-list          List containers and their IPs
lxc lxc-go [name]     Enter a container (default: last active)
lxc lxc-rm [name]     Remove a container (force)
lxc lxc-ssh [name]    Install and configure SSH
```

---

### Security Model

* No hidden privilege escalation
* No automatic network exposure
* SSH installation is explicit
* No telemetry or remote calls

---

### Project Scope

This project intentionally avoids Docker, orchestration layers, configuration DSLs, and cloud integrations.

---

### License

This project is licensed under **DAL-1.0**.
Only the English version of the license is legally binding. Translations are provided for convenience only.

---

## Français

> Traduction informative. La version anglaise fait foi.

### Présentation

LXC G-World Tools est une boîte à outils légère et locale destinée à simplifier la gestion quotidienne des conteneurs LXC sur les postes Linux.

Ce projet n’est **ni une plateforme**, **ni un framework**, **ni une abstraction cloud**. Il s’agit d’un ensemble pragmatique de scripts Bash pour les administrateurs et développeurs recherchant contrôle et clarté.

---

### Philosophie

* Approche locale avant tout
* Scripts Bash plutôt que boîtes noires
* Lisibilité humaine avant astuce
* Dépendances minimales
* Comportement prévisible

---

### Fonctionnalités

* Création et démarrage rapide de conteneurs
* Connexion au dernier conteneur actif
* Liste des conteneurs et adresses IP
* Installation SSH explicite
* Gestion simple du cycle de vie

---

### Installation

Voir la section correspondante en anglais.

---

### Licence

Projet distribué sous licence **DAL-1.0**. Traduction fournie à titre informatif.

---

## Español

> Traducción informativa. La versión inglesa es la legalmente vinculante.

### Presentación

LXC G-World Tools es una caja de herramientas ligera y local diseñada para simplificar la gestión diaria de contenedores LXC en sistemas Linux.

Este proyecto no es una plataforma ni un framework ni una abstracción cloud. Es un conjunto pragmático de scripts Bash para administradores y desarrolladores que valoran el control y la simplicidad.

---

### Filosofía

* Enfoque local
* Scripts Bash en lugar de cajas negras
* Claridad antes que complejidad
* Dependencias mínimas

---

### Funcionalidades

* Creación y arranque rápido de contenedores
* Acceso al último contenedor activo
* Listado de contenedores e IPs
* Configuración SSH explícita
* Gestión simple del ciclo de vida

---

### Instalación

Consultar la sección inglesa.

---

### Licencia

Distribuido bajo licencia **DAL-1.0**. Traducción solo informativa.

