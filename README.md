# 🧹 Ataraxsia Cleaner - Doomsday Remover

[![PowerShell Version](https://img.shields.io/badge/PowerShell-5.1+-blue.svg)](https://github.com/PowerShell/PowerShell)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows-blue.svg)](https://www.microsoft.com/windows)

## 📌 Описание

**Ataraxsia Cleaner** — это мощный инструмент для обнаружения и полного удаления **Doomsday Client** с компьютеров под управлением Windows. Скрипт анализирует Prefetch файлы Java, находит вредоносные JAR/EXE файлы и безопасно удаляет их вместе с кэшем.

## ✨ Возможности

- 🔍 **Автоматическое обнаружение** Doomsday Client через анализ Prefetch
- 🗑️ **Безопасное удаление** всех связанных файлов
- 🧹 **Очистка Java кэша** для полного удаления следов
- ⚡ **Завершение Java процессов** перед удалением
- 🛡️ **Подтверждение действия** (требуется ввод "DELETE")
- 📊 **Детальный отчет** об удаленных файлах
- 🎨 **Красивый ASCII баннер** в стиле "утка"

## 🚀 Быстрый запуск (один клик)

Скопируйте и вставьте эту команду в **PowerShell (от имени Администратора)**:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; iex (New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/nexusdevdav/cleaner/main/ataraxsia-cleaner.ps1')
