# ✦ SAMI // Arch Linux Rice (Niri + Noctalia)

Минималистичный тёмный сетап для **Arch Linux** на базе скроллируемого Wayland-композитора **Niri** и оболочки **Noctalia Shell**, вдохновлённый ночной эстетикой северных земель Саами и *Arknights: Endfield*.

---

## ◈ Превью

| Чистый рабочий стол (Noctalia Bar) | Терминал (Alacritty + Fastfetch + Starship) |
| :---: | :---: |
| ![Desktop Preview](assets/desktop.png) | ![Terminal Preview](assets/terminal.png) |


## ◈ Основные компоненты

| Категория | Программа / Тема | Описание |
| :--- | :--- | :--- |
| **Композитор** | [Niri](https://github.com/niri-wm/niri) | Скроллируемый тайловый Wayland-композитор с матовым размытием окон |
| **Оболочка / Бар** | [Noctalia Shell](https://noctalia.dev/shell) | Верхняя панель, центр управления, уведомления и экран блокировки |
| **Терминал** | `alacritty-sixel-git` | Терминал с поддержкой протокола Sixel и матовой прозрачностью |
| **Шелл и промпт** | `zsh` + [Starship](https://starship.rs) | Кастомный промпт в стиле тактического терминала с Transient Prompt |
| **Системная сводка** | [Fastfetch](https://github.com/fastfetch-cli/fastfetch)| Вывод информации о системе с круглым Sixel-бейджем |
| **Лаунчер** | `rofi` | Лаунчер приложений в единой тёмной палитре |
| **Темы GTK / Qt** | `adw-gtk3-dark` + `Darkly` (`qt6ct`) | Адаптированные темы с полупрозрачными фонами и плотными меню |
| **Мониторинг и звук** | `btop` + `cava` | Тема `typhoeus` для `btop` и градиентный эквалайзер для `cava` |
| **Редактор и мессенджер** | `GNOME Text Editor` + `Telegram Desktop` | XML-схема подсветки `typhoeus.xml` и архив темы `.tdesktop-theme` |
| **Шрифты** | `Wix Madefor Display`, `Inter`, `Unbounded`, `Iosevka Nerd` | Разделение шрифтов для панели, окон, часов и терминала |
| **Курсоры** | `Catppuccin Mocha Mauve` | Тёмный курсор с лавандовой окантовкой (`24px`) |

---

## ◈ Цветовая палитра

* **Основной фон (`Background`):** `#11131a`
* **Вторичный фон / панели (`Surface`):** `#191c26`
* **Границы и разделители (`Outline`):** `#323747` / `#43495c`
* **Основной текст (`Foreground`):** `#e1e4ee`
* **Приглушённый текст (`Muted`):** `#858ca0`
* **Основной акцент (`Lavender`):** `#a38be0`
* **Вторичный акцент (`Ice Cyan`):** `#5ec7c7`
* **Статусы (`Green / Yellow / Coral`):** `#6cb89e` / `#d8ba7c` / `#cf6374`

---

## ◈ Структура репозитория

```text
dotfiles/
├── alacritty/      # Конфиг Alacritty с поддержкой Sixel и прозрачностью
├── btop/           # Тема typhoeus.theme для btop
├── cava/           # Конфиг аудиvisualизатора cava с 4-ступенчатым градиентом
├── editor/         # Схема подсветки синтаксиса для GNOME Text Editor (GtkSourceView 5)
├── fastfetch/      # Конфиг config.jsonc и круглый Sixel-бейдж
├── fontconfig/     # Правила fontconfig (табличные цифры tnum)
├── gtk/            # Переопределения прозрачности и теней для GTK 3.0 и GTK 4.0
├── niri/           # Конфигурация композитора Niri (разбитая на модули)
├── noctalia/       # Экспортированные настройки и палитра Noctalia Shell
├── qt/             # Настройки qt6ct и стиля Darkly
├── rofi/           # Тема и конфиг Rofi
├── starship/       # Конфиг промпта starship.toml
├── telegram/       # Готовая тема typhoeus.tdesktop-theme для Telegram Desktop
├── wallpapers/     # Обои рабочего стола
├── zsh/            # Конфиг .zshrc с плагинами и Transient Prompt
├── install.sh      # Скрипт автоматической установки пакетов и развёртывания
└── README.md       # Документация репозитория
```

---

## ◈ Установка

1. **Клонируйте репозиторий:**
   ```bash
   git clone https://github.com/shir0kitsune/typhoeus-rice.git ~/dotfiles
   cd ~/dotfiles
   ```

2. **Запустите установочный скрипт:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
   > Скрипт автоматически установит необходимые зависимости из `pacman` и AUR (при отсутствии `paru` или `yay` соберёт `paru-bin`), создаст резервную копию текущих конфигов в `~/.dotfiles_backup_*`, скопирует новые файлы и применит настройки GTK.

3. **Ручные шаги после установки:**
   * **Telegram Desktop:** перетащите файл `~/typhoeus.tdesktop-theme` в окно клиента и нажмите **Применить тему**.
   * **GNOME Text Editor:** откройте **Параметры (`Ctrl+,`)** и выберите схему **Typhoeus**.
   * **Noctalia Greeter (опционально):** в настройках Noctalia перейдите в *Security → Noctalia Greeter* и нажмите **Sync Now**, чтобы применить тему к экрану входа.

