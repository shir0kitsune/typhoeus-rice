#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "✦ Установка пакетов из официальных репозиториев Arch Linux..."
sudo pacman -S --needed --noconfirm \
    git base-devel fastfetch starship btop cava rofi greetd noctalia-greeter \
    inter-font ttf-iosevka-nerd zsh-autosuggestions zsh-syntax-highlighting \
    adw-gtk-theme niri noctalia xdg-desktop-portal-gnome xdg-desktop-portal-gtk \
    xwayland-satellite polkit wl-mirror noto-fonts noto-fonts-cjk noto-fonts-emoji \
    gnome-text-editor resources gnome-keyring pipewire pipewire-pulse pipewire-alsa \
    networkmanager bluez bluez-utils wireplumber

# Проверяем наличие AUR-хелпера; если нет — ставим paru-bin
AUR_HELPER=$(command -v paru || command -v yay || true)
if [ -z "$AUR_HELPER" ]; then
    echo "✦ AUR-хелпер не найден. Автоустановка paru-bin..."
    TMP_AUR=$(mktemp -d)
    git clone https://archlinux.org/paru-bin.git "$TMP_AUR/paru-bin"
    (cd "$TMP_AUR/paru-bin" && makepkg -si --noconfirm)
    rm -rf "$TMP_AUR"
    AUR_HELPER="paru"
fi

echo "✦ Установка пакетов из AUR ($AUR_HELPER)..."
$AUR_HELPER -S --needed --noconfirm \
    ttf-wix-madefor-display qt6ct-kde \
    catppuccin-cursors-mocha alacritty-sixel-git darkly-bin

echo "✦ Установка шрифтов, отсутствующих в AUR (Unbounded, Wix Madefor Display)..."
TMP_FONTS=$(mktemp -d)
git clone --depth 1 --filter=blob:none --sparse https://github.com/google/fonts "$TMP_FONTS"
(
    cd "$TMP_FONTS"
    git sparse-checkout set ofl/unbounded ofl/wixmadefordisplay
)

sudo mkdir -p /usr/share/fonts/Unbounded /usr/share/fonts/WixMadeforDisplay
sudo cp -f "$TMP_FONTS/ofl/unbounded/"*.ttf /usr/share/fonts/Unbounded/
sudo cp -f "$TMP_FONTS/ofl/wixmadefordisplay/"*.ttf /usr/share/fonts/WixMadeforDisplay/
sudo chmod 644 /usr/share/fonts/Unbounded/*.ttf /usr/share/fonts/WixMadeforDisplay/*.ttf

rm -rf "$TMP_FONTS"
sudo fc-cache -fv >/dev/null

copy_pkg() {
    local pkg="$1"
    if [ -d "$DOTFILES_DIR/$pkg" ]; then
        cp -rf "$DOTFILES_DIR/$pkg/." "$HOME/"
    fi
}

for dir in niri noctalia alacritty fastfetch rofi gtk-3.0 gtk-4.0 qt6ct btop cava fontconfig; do
    if [ -d "$HOME/.config/$dir" ]; then
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
done
[ -f "$HOME/.config/starship.toml" ] && cp "$HOME/.config/starship.toml" "$BACKUP_DIR/"
[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$BACKUP_DIR/"

echo "✦ Развёртывание конфигов из $DOTFILES_DIR..."
for pkg in niri noctalia alacritty fastfetch starship zsh rofi gtk qt btop cava editor fontconfig sounds telegram wallpapers; do
    copy_pkg "$pkg"
done

if command -v gsettings >/dev/null 2>&1; then 
    
fi

echo "✦ Применение обоев для Noctalia v5..."
WALLPAPER_PATH="$HOME/.local/share/wallpapers/typhoeus.jpg"
if pgrep -x "noctalia" >/dev/null 2>&1 && [ -f "$WALLPAPER_PATH" ]; then
    noctalia msg wallpaper set "$WALLPAPER_PATH" 2>/dev/null || \
    noctalia wallpaper set "$WALLPAPER_PATH" 2>/dev/null || true
fi

echo "✦ Применение настроек шрифта, темы и курсоров для GTK..."
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.interface font-name 'Inter 10'
    gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    gsettings set org.gnome.desktop.interface cursor-theme 'catppuccin-mocha-mauve-cursors'
    gsettings set org.gnome.desktop.interface cursor-size 24
    gsettings set org.gnome.desktop.sound theme-name 'talos'
fi

echo "✦ Настройка greetd и noctalia-greeter..."
[ -f /etc/greetd/config.toml ] && sudo cp /etc/greetd/config.toml "$BACKUP_DIR/greetd_config.toml.bak"
sudo mkdir -p /etc/greetd
sudo tee /etc/greetd/config.toml >/dev/null << 'GREETD_EOF'
[terminal]
vt = 1

[default_session]
command = "noctalia-greeter"
user = "greeter"
GREETD_EOF

# Отключаем конфликтующие дисплейные менеджеры, если были включены ранее
for dm in sddm gdm lightdm ly lxdm; do
    if systemctl is-enabled "${dm}.service" >/dev/null 2>&1; then
        sudo systemctl disable "${dm}.service"
    fi
done
sudo systemctl enable greetd.service

echo "✦ Обновление кэша шрифтов..."
fc-cache -fv >/dev/null

echo ""
echo "✓ Установка завершена! Бэкап старых файлов сохранён в: $BACKUP_DIR"
echo "  • Для применения темы Telegram Desktop импортируйте ~/typhoeus.tdesktop-theme в клиенте."
echo "  • В GNOME Text Editor выберите цветовую схему 'Typhoeus' в параметрах."
echo "  • Перезапустите сессию Niri для применения всех изменений."
