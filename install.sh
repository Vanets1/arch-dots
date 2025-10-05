#!/bin/bash

# Цвета для вывода
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
NC="\033[0m" # No Color

echo -e "${GREEN}Начинаем установку конфигов...${NC}"

# --- Резервное копирование ---
BACKUP_DIR=~/dotfiles_backup_$(date +%Y%m%d_%H%M%S)
echo -e "${YELLOW}Создаем резервную копию существующих конфигов в ${BACKUP_DIR}${NC}"
mkdir -p "$BACKUP_DIR"

# Файлы и папки для бэкапа
files_to_backup=(".config/hypr" ".config/kitty" ".config/dunst" ".config/rofi" ".config/eww" ".zshrc" "bin")

for item in "${files_to_backup[@]}"; do
    if [ -e ~/"$item" ]; then
        echo "  -> Бэкап ~/$item"
        mv ~/"$item" "$BACKUP_DIR/"
    fi
done

# --- Установка пакетов ---
echo -e "${GREEN}Устанавливаем пакеты из packages.txt...${NC}"
echo -e "${YELLOW}Вам потребуется ввести пароль администратора.${NC}"
sudo pacman -S --needed - < packages.txt || echo -e "${YELLOW}Не удалось установить некоторые пакеты. Возможно, они из AUR. Установите их вручную с помощью yay или paru.${NC}"


# --- Копирование новых конфигов ---
echo -e "${GREEN}Копируем новые файлы конфигурации...${NC}"
cp -r .config/* ~/.config/
cp .zshrc ~/.zshrc
if [ -d ./bin ]; then
    cp -r bin ~/
    chmod +x ~/bin/* # Делаем скрипты исполняемыми
fi

echo -e "${GREEN}Установка завершена!${NC}"
echo -e "Пожалуйста, перезапустите терминал или выйдите из системы и войдите снова, чтобы применить все изменения."
