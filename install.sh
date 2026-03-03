#!/bin/bash

# Script de instalación de dotfiles
# Hace backup de archivos existentes y crea enlaces simbólicos

set -e

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "🔧 Instalando dotfiles desde $DOTFILES_DIR"
echo "📦 Backup de archivos existentes en $BACKUP_DIR"

# Crear directorio de backup
mkdir -p "$BACKUP_DIR"
mkdir -p "$BACKUP_DIR/.config"

# Lista de archivos a enlazar
files=(
    ".bashrc"
    ".zshrc"
    ".zshenv"
    ".gitconfig"
    ".tmux.conf"
    ".tmux.reset.conf"
    ".fzf.bash"
    ".fzf.zsh"
)

# Lista de directorios en .config
config_items=(
    "nvim"
    "tmux"
    "lazygit"
    "k9s"
    "htop"
    "micro"
    "starship.toml"
)

echo ""
echo "📋 Haciendo backup de archivos existentes..."

# Backup y enlace de archivos raíz
for file in "${files[@]}"; do
    if [ -e "$HOME/$file" ] && [ ! -L "$HOME/$file" ]; then
        echo "  Backup: $file"
        mv "$HOME/$file" "$BACKUP_DIR/$file"
    elif [ -L "$HOME/$file" ]; then
        echo "  Removiendo enlace existente: $file"
        rm "$HOME/$file"
    fi
done

# Backup y enlace de items en .config
for item in "${config_items[@]}"; do
    if [ -e "$HOME/.config/$item" ] && [ ! -L "$HOME/.config/$item" ]; then
        echo "  Backup: .config/$item"
        mv "$HOME/.config/$item" "$BACKUP_DIR/.config/$item"
    elif [ -L "$HOME/.config/$item" ]; then
        echo "  Removiendo enlace existente: .config/$item"
        rm "$HOME/.config/$item"
    fi
done

echo ""
echo "🔗 Creando enlaces simbólicos..."

# Crear enlaces para archivos raíz
for file in "${files[@]}"; do
    if [ -e "$DOTFILES_DIR/$file" ]; then
        echo "  Enlazando: $file"
        ln -sf "$DOTFILES_DIR/$file" "$HOME/$file"
    fi
done

# Crear enlaces para items en .config
for item in "${config_items[@]}"; do
    if [ -e "$DOTFILES_DIR/.config/$item" ]; then
        echo "  Enlazando: .config/$item"
        ln -sf "$DOTFILES_DIR/.config/$item" "$HOME/.config/$item"
    fi
done

echo ""
echo "✅ ¡Instalación completada!"
echo "📦 Backup guardado en: $BACKUP_DIR"
echo ""
echo "💡 Próximos pasos:"
echo "   - Recarga tu shell: exec zsh (o exec bash)"
echo "   - Si algo sale mal, restaura desde: $BACKUP_DIR"
