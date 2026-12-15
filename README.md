# Arch Linux | Hyprland + Noctalia

Рабочий стол на Wayland с мозаичной раскладкой Dwindle, панелью Noctalia и полупрозрачным терминалом Kitty. В комплекте есть меню Wofi, настройки Fish и блокировка экрана через Hypridle и Hyprlock.

![Терминал Kitty с Fastfetch в Hyprland](docs/screenshots/kitty.png)

На снимке показана авторская конфигурация Fastfetch с блоками Hardware и Software и компактным логотипом Arch. В этой сборке Fish запускает упрощённый вывод Fastfetch.

[Палитры](#палитры) · [Выбор обоев](#выбор-обоев) · [Установка](#установка) · [Управление](#управление) · [Настройка](#настройка) · [Обновление и откат](#обновление-и-откат)

## Рабочий стол

![Рабочие столы, медиаплеер и часы на панели Noctalia](docs/screenshots/panel.png)

На панели выделен седьмой рабочий стол. Нажмите `Super + 7`, затем дважды `Super + Space`. Hyprland расположит терминалы рядом. Переключайте фокус с помощью `Super + стрелка`. Чтобы поменять окна местами, добавьте `Shift`.

## Палитры

При смене обоев Noctalia строит палитру по схеме `m3-content`. Цвет выделенного рабочего стола на панели меняется вместе с акцентом Hyprland. Kitty получает цвета из той же палитры через [шаблон темы](home/.config/kitty/themes/noctalia.conf).

| Закат над городом | Морской берег | Маяк |
| :---: | :---: | :---: |
| [![Коралловая панель на фоне города](docs/screenshots/sunset.png)](docs/screenshots/sunset.png) | [![Голубая панель на фоне моря](docs/screenshots/sea.png)](docs/screenshots/sea.png) | [![Сиренево-голубая панель на фоне маяка](docs/screenshots/light.png)](docs/screenshots/light.png) |
| `#FFB3AF` | `#82CFFF` | `#B3C5FF` |
| ![Красный контур курсора](docs/screenshots/sunset-pointer.png) | ![Голубой контур курсора](docs/screenshots/sea-pointer.png) | ![Синий контур курсора](docs/screenshots/light-pointer.png) |
| Moga Neon Red | Moga Neon Sky | Moga Neon Blue |
| [Обои с городом](https://github.com/dharmx/walls/blob/main/architecture/a_city_skyline_with_mountains_in_the_background.png) | [Обои с морем](https://github.com/dharmx/walls/blob/main/m-26.jp/a_beach_with_trees_and_flowers.jpg) | [Обои с маяком](https://github.com/dharmx/walls/blob/main/m-26.jp/a_lighthouse_with_a_large_cloud_of_pink_clouds.jpg) |

Нажмите на снимок, чтобы рассмотреть панель. Под каждым кадром показаны акцент Noctalia и курсор крупным планом. В авторском сеансе локальный шаблон `cursor-theme` подбирает установленный вариант Moga Neon с ближайшим цветовым тоном. Поэтому оттенок контура может немного отличаться от акцента панели.

## Выбор обоев

![Открытая панель Wallpaper Carousel с маяком в центре и соседними обоями по сторонам](docs/screenshots/picker.png)

В авторской конфигурации `Super + Shift + W` открывает [Wallpaper Carousel](https://github.com/motor-dev/wallpaperCarousel). Стрелки `←` и `→` перемещают изображения. Нажмите `Enter`, чтобы установить выбранный фон, или `Esc`, чтобы закрыть панель.

Для такой же панели установите и включите плагин в Noctalia, укажите папку со своими обоями и добавьте в [binds.lua](home/.config/hypr/modules/binds.lua) после определения `mainMod` следующую привязку.

```lua
hl.bind(mainMod .. " + SHIFT + W",
    hl.dsp.exec_cmd("noctalia msg plugin yngwe/wallpaperCarousel:service all toggle"))
```

Снимки сделаны 15 декабря 2026 года в авторском сеансе. Публичная сборка применяет палитру к Hyprland и Kitty. Карусель, локальный шаблон курсора, темы Moga Neon и обои устанавливаются отдельно. На панели авторского сеанса также виден виджет буфера обмена.

## Установка

Конфигурация рассчитана на Arch Linux с Hyprland, который поддерживает Lua и интерфейс `hl`. Для проверки использовался Hyprland 0.57.2. Установщик работает с обычной структурой каталогов `~/.config` и `~/.local/state`.

| Назначение | Что потребуется |
| --- | --- |
| Установка из локальной копии | Python 3, для клонирования также Git |
| Окружение | Hyprland, Noctalia с командой `noctalia`, Hypridle, Hyprlock, `pidof`, systemd-logind |
| Терминал и меню | Kitty, Fish в `/usr/bin/fish`, Fastfetch, lsd, bat, zoxide, Wofi, JetBrains Mono |
| Отдельные горячие клавиши | Nautilus, Firefox, btop, Hyprshot, Hyprpicker, brightnessctl и playerctl |

Из корня скачанного проекта выполните предварительную проверку под обычной учётной записью.

```bash
python3 install.py
```

[Установщик](install.py) читает [список файлов](files.txt). Метка `ADD` означает, что файл будет создан, `KEEP` – содержимое совпадает, `DIFF` – по этому пути уже есть другой файл. При конфликте или символической ссылке установщик останавливается до копирования. Сохраните текущие настройки и сравните отличающиеся файлы вручную.

Для пробы можно указать пустой существующий каталог вместо домашней папки. Например, в Bash выполните

```bash
preview=$(mktemp -d)
python3 install.py --target "$preview" --apply
XDG_CONFIG_HOME="$preview/.config" Hyprland --verify-config -c "$preview/.config/hypr/hyprland.lua"
```

Для установки в домашнюю папку завершите графический сеанс, войдите в текстовую консоль и из каталога проекта выполните

```bash
python3 install.py --apply
```

Войдите в Hyprland и проверьте `hyprctl configerrors`. Откройте Kitty, вызовите Wofi и проверьте блокировку через `Super + L`. Перед проверкой убедитесь, что знаете пароль локальной учётной записи.

## Управление

`Super` – клавиша с логотипом Windows. Полный список сочетаний находится в [binds.lua](home/.config/hypr/modules/binds.lua).

| Сочетание | Действие |
| --- | --- |
| `Super + Space` / `Super + T` | Открыть Kitty / запустить btop в Kitty |
| `Super + R` | Открыть меню приложений Wofi |
| `Super + E` / `Super + B` | Открыть Nautilus / Firefox |
| `Super + 1…9` / `Super + 0` | Перейти на столы 1–9 / 10 |
| `Super + Shift + цифра` | Перенести активное окно на выбранный стол |
| `Super + стрелка` / `Super + Shift + стрелка` | Перевести фокус / поменять окна местами |
| `Super + V` | Переключить плавающий режим окна |
| `Super + C` / `Super + L` | Закрыть окно / заблокировать сеанс |
| `Print` / `Super + Print` / `Super + Shift + Print` | Снять экран / окно / область через Hyprshot |
| `Super + Shift + P` | Выбрать цвет и скопировать его код |
| `Alt + Shift` | Переключить английскую и русскую раскладки |
| `Super + S` | Показать или скрыть специальный рабочий стол |
| `Super + Shift + S` | Перенести туда активное окно |

## Настройка

[hyprland.lua](home/.config/hypr/hyprland.lua) подключает модули из [modules/](home/.config/hypr/modules/), затем применяет палитру [noctalia.lua](home/.config/hypr/noctalia.lua).

- Меняйте масштаб и режим экрана в [monitors.lua](home/.config/hypr/modules/monitors.lua). По умолчанию Hyprland выбирает их автоматически.
- Раскладки и жесты задаются в [input.lua](home/.config/hypr/modules/input.lua). Горизонтальный жест тремя пальцами переключает рабочие столы.
- За прозрачность, размытие, отступы и анимацию отвечает [decorations.lua](home/.config/hypr/modules/decorations.lua). У Kitty есть собственные [параметры прозрачности и курсора](home/.config/kitty/kitty.conf).
- [Noctalia](home/.local/state/noctalia/settings.toml) группирует рабочие столы, звук, часы и системные индикаторы. Внизу экрана появляется автоматически скрываемая панель приложений.
- [При входе](home/.config/hypr/modules/autostart.lua) запускаются Noctalia и Hypridle. Через пять минут бездействия [Hypridle](home/.config/hypr/hypridle.conf) запрашивает блокировку сеанса. Цвета и поле ввода пароля задаёт [Hyprlock](home/.config/hypr/hyprlock.conf).
- [Fish](home/.config/fish/config.fish) показывает Fastfetch при открытии интерактивного терминала. Для просмотра файлов используются lsd и bat. Для перехода по часто посещаемым каталогам доступна команда `z`.

## Обновление и откат

После обновления проекта снова запустите предварительную проверку. Для просмотра различий используйте, например, `diff -u ~/.config/hypr/modules/binds.lua home/.config/hypr/modules/binds.lua`. Перенесите нужные изменения вручную.

При прерывании установки повторите проверку. Уже скопированные файлы получат метку `KEEP`. Для отката восстановите резервную копию и уберите только файлы, отмеченные `ADD` при первом запуске. Учитывайте изменения, которые приложения могли сохранить после установки.

## Источники

В модулях использованы примеры конфигурации [Hyprland](https://github.com/hyprwm/Hyprland/tree/v0.57.2). Условия их распространения приведены в [BSD 3-Clause](NOTICE-Hyprland.txt). Палитры для Hyprland и Kitty созданы с помощью Noctalia.
