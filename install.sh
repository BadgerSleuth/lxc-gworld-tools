#!/bin/bash

# Configuration des chemins
DEST_DIR="$HOME/.gworld"
PROJECT_SCRIPTS="scripts"

echo "=========================================="
echo "📦 Installation de LXC G-World Tools"
echo "=========================================="

# 1. Création du répertoire de destination
if [ ! -d "$DEST_DIR" ]; then
    mkdir -p "$DEST_DIR"
    echo "✅ Répertoire $DEST_DIR créé."
fi

# 2. Initialisation du fichier de mémoire (si inexistant)
if [ ! -f "$DEST_DIR/.last_ct" ]; then
    touch "$DEST_DIR/.last_ct"
    echo "📝 Fichier mémoire .last_ct initialisé."
fi

# 3. Copie des scripts
if [ -d "$PROJECT_SCRIPTS" ]; then
    cp "$PROJECT_SCRIPTS"/* "$DEST_DIR/"
    chmod +x "$DEST_DIR"/*
    echo "🚀 Scripts installés et rendus exécutables dans $DEST_DIR."
else
    echo "❌ Erreur : Le dossier '$PROJECT_SCRIPTS' est introuvable."
    exit 1
fi

# 4. Configuration du PATH et des Alias dans le .bashrc
echo "🔧 Configuration du .bashrc..."

# On vérifie si .gworld est déjà dans le PATH pour éviter les doublons
if ! grep -q ".gworld" "$HOME/.bashrc"; then
    cat <<EOF >> "$HOME/.bashrc"

# --- LXC G-World Tools ---
export PATH="\$HOME/.gworld:\$PATH"
alias lxc='\$HOME/.gworld/lxc'
alias lxc-h='\$HOME/.gworld/lxc'
# -------------------------
EOF
    echo "✅ PATH et Alias ajoutés au .bashrc."
else
    echo "ℹ️ Configuration déjà présente dans le .bashrc."
fi

echo ""
echo "=========================================="
echo "🎉 Installation terminée !"
echo "👉 Lancez : source ~/.bashrc"
echo "👉 Puis tapez : lxc"
echo "=========================================="
