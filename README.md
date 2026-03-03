# Dotfiles Installation Guide

Este repositorio contiene mi configuración personal para Linux. Incluye configuraciones para Zsh, Tmux, Neovim, y otras herramientas de desarrollo.

## 📦 Contenido

- **Shell**: `.zshrc`, `.zshenv`, `.bashrc`
- **Git**: `.gitconfig`
- **Tmux**: `.tmux.conf`, `.tmux.reset.conf`
- **FZF**: `.fzf.bash`, `.fzf.zsh`
- **Aplicaciones en `.config/`**:
  - `nvim` - Neovim (AstroNvim)
  - `tmux` - Configuración adicional de tmux
  - `lazygit` - Interfaz Git
  - `k9s` - Interfaz Kubernetes
  - `htop` - Monitor de procesos
  - `micro` - Editor de texto
  - `starship.toml` - Prompt del shell

## 🚀 Instalación Rápida

### 1. Clonar el repositorio

```bash
git clone <tu-repo-url> ~/dotfiles
cd ~/dotfiles
```

### 2. Configurar locale (inglés)

```bash
# Descomentar en_US.UTF-8 en /etc/locale.gen
sudo sed -i 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen

# Generar locale
sudo locale-gen en_US.UTF-8

# Actualizar configuración del sistema
sudo update-locale LANG=en_US.UTF-8
```

### 3. Ejecutar script de instalación

```bash
./install.sh
```

Este script:
- ✅ Hace backup automático de tus archivos existentes en `~/dotfiles_backup_[fecha]`
- ✅ Crea enlaces simbólicos desde `~/dotfiles` a tu home
- ✅ Es seguro - no perderás ninguna configuración anterior

### 4. Recargar el shell

```bash
exec zsh
```

## 🔧 Dependencias Necesarias

### Homebrew (Linuxbrew)

```bash
# Instalar Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Agregar Homebrew al PATH (sigue las instrucciones post-instalación)
# Normalmente:
echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
```

### Herramientas instaladas con Homebrew

```bash
# Autojump (navegación rápida de directorios)
brew install autojump
```

### Herramientas esenciales

```bash
# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Zsh plugins
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# FZF (fuzzy finder)
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

# Starship prompt
curl -sS https://starship.rs/install.sh | sh

# TPM (Tmux Plugin Manager)
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

### Herramientas opcionales

```bash
# Neovim (última versión)
# Consulta: https://github.com/neovim/neovim/releases

# Lazygit
# Consulta: https://github.com/jesseduffield/lazygit#installation

# K9s
# Consulta: https://k9scli.io/topics/install/

# Node.js (para plugins de Neovim)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install --lts
```

## 📝 Modificaciones Realizadas

### Cambios en `.zshrc`

1. **Removido plugin kubetail** (no disponible)
   ```diff
   - plugins=(... kubetail ...)
   + plugins=(git zsh-syntax-highlighting zsh-autosuggestions sudo colored-man-pages docker web-search copypath copyfile jsontools copybuffer kubectl vi-mode)
   ```

2. **Comentada línea específica de WSL**
   ```diff
   - [[ -o interactive ]] || return
   + # [[ -o interactive ]] || return  # WSL specific - commented out for native Linux
   ```

3. **Movido kubectl completion después de oh-my-zsh**
   - Antes estaba antes de `source $ZSH/oh-my-zsh.sh`
   - Ahora se carga al final para evitar errores de `compdef`

4. **Agregado soporte para autojump**
   ```bash
   [ -f /home/linuxbrew/.linuxbrew/etc/profile.d/autojump.sh ] && . /home/linuxbrew/.linuxbrew/etc/profile.d/autojump.sh
   ```

### Cambios en `.tmux.conf`

1. **Removido plugin duplicado con nombre incorrecto**
   ```diff
   - set -g @plugin 'omerxx/tmux-sessionssssssss'
   ```

### Configuración de Locale

Los archivos `.zshrc` están configurados para usar `en_US.UTF-8`:
```bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
```

## 🎯 Post-Instalación

### Tmux Plugins

1. Abre tmux: `tmux`
2. Instala plugins: `Prefix + I` (normalmente `Ctrl+b` luego `I` mayúscula)
3. Espera a que se instalen todos los plugins

### Neovim Plugins

1. Abre Neovim: `nvim`
2. Los plugins de AstroNvim se instalarán automáticamente en el primer inicio

### Configurar Git

Edita `~/.gitconfig` o usa comandos:
```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"
```

## 🔄 Actualización

Para actualizar los dotfiles:

```bash
cd ~/dotfiles
git pull
```

Los cambios se reflejarán automáticamente ya que usas enlaces simbólicos.

## 🗂️ Estructura del Repositorio

```
dotfiles/
├── .bashrc
├── .zshrc
├── .zshenv
├── .gitconfig
├── .tmux.conf
├── .tmux.reset.conf
├── .fzf.bash
├── .fzf.zsh
├── .config/
│   ├── nvim/
│   ├── tmux/
│   ├── lazygit/
│   ├── k9s/
│   ├── htop/
│   ├── micro/
│   └── starship.toml
├── install.sh
└── README.md
```

## 🆘 Troubleshooting

### Error: "command not found: compdef"

**Solución**: Asegúrate de que `kubectl completion` se carga después de oh-my-zsh. Ya está corregido en esta configuración.

### Error: locale settings

**Solución**: Ejecuta los comandos de configuración de locale mencionados arriba.

### Error: plugin 'kubetail' not found

**Solución**: Ya removido de la configuración.

### Error: tmux plugin download fail

**Solución**: Verifica tu conexión a internet y que los nombres de los plugins sean correctos.

### Restaurar backup

Si algo sale mal, puedes restaurar desde el backup:

```bash
# Encuentra tu backup
ls -la ~/ | grep dotfiles_backup

# Restaurar todo
cp -r ~/dotfiles_backup_YYYYMMDD_HHMMSS/.* ~/
```

## ⌨️ Keybindings Importantes

### Tmux
- `Prefix`: `Ctrl+b`
- `Prefix + I`: Instalar plugins
- `Prefix + U`: Actualizar plugins
- `Prefix + o`: Abrir sessionx (selector de sesiones)

### Zsh
- `Ctrl+P`: Búsqueda hacia arriba en historial
- `Ctrl+N`: Búsqueda hacia abajo en historial
- Modo Vi activado por defecto

### FZF
- `Ctrl+R`: Búsqueda en historial de comandos
- `Ctrl+T`: Búsqueda de archivos
- `Alt+C`: Cambiar a directorio

### Autojump
- `j [directorio]`: Saltar a un directorio usado frecuentemente
- Ejemplo: `j dotfiles` - salta a ~/dotfiles
- `jc [directorio]`: Saltar a un subdirectorio del directorio actual

## 📄 Licencia

Configuración personal. Úsala libremente y modifícala según tus necesidades.

## 🤝 Contribuciones

Este es mi entorno personal, pero siéntete libre de hacer fork y adaptarlo a tus necesidades.

---

**Última actualización**: 2026-03-03
