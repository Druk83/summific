# Summific v0.1.0 - Code Combiner Tool

**Summific** is a professional Windows desktop application designed to streamline code analysis and project management. It intelligently combines all source code files from any directory into organized, readable text files, making it perfect for code reviews, documentation, analysis, project archiving, and AI usage.

## What is Summific?

Summific solves the common problem of needing to analyze or review entire codebases at once. Instead of opening dozens of files individually, Summific automatically:

- **Scans** your entire project directory recursively
- **Identifies** source code files across 20+ programming languages
- **Combines** files by type into organized output files
- **Maintains** original file structure and formatting
- **Filters** out unnecessary files (binaries, dependencies, build artifacts)

Whether you're conducting code reviews, preparing documentation, working with AI tools, or need to process your code with external systems, Summific provides a clean, organized view of your entire project in minutes.

## Key Benefits

**For Developers:**
- Quick project overview and code analysis
- Simplified code review process
- Easy project documentation preparation
- Efficient codebase backup and archiving

**For Teams:**
- Standardized code review format
- Simplified knowledge transfer
- Consistent project documentation
- Easy code sharing and collaboration

**For Analysis:**
- Perfect input format for code analysis tools
- Organized structure for automated processing
- Clean, formatted output ready for analysis

**For AI/ML Integration:**
- Summific output is ideal for feeding source code into LLMs (Large Language Models)
- Perfect for training data preparation, fine-tuning, and prompt-based analysis
- Ensures input cleanliness and uniformity for optimal token usage
- Facilitates semantic code search and embedding generation

## Installation

**Simple One-Click Installation:**

1. **Download** the Summific package
2. **Right-click** on `install.bat`
3. Select **"Run as administrator"**  
4. Click **"Yes"** when Windows asks for permission
5. Wait for installation to complete (10-15 seconds)
6. **Done!** Summific is now integrated into Windows

## How to Use Summific

### Quick Start - Context Menu Integration

After installation, using Summific is as simple as right-clicking:

1. **Navigate** to your project folder in Windows Explorer
2. **Right-click** on the folder (or inside the folder)
3. **Select** "Combine this folder with Summific"

<img src="context_menu_screenshot.png" alt="Right-click context menu showing Summific integration" width="450">

**That's it!** Summific will automatically process your project and show results.

### Alternative Usage Methods

**Start Menu:**
- Press **Windows key** → Search **"Summific"** → Launch interactive mode

**Command Line:**
```bash
file-harvest --directory "C:\path\to\your\project"
```

## Output and Results

Summific creates organized output in `%USERPROFILE%\Summific\[ProjectName]\` directory:

**Example Output Structure:**
```
C:\Users\[YourName]\Summific\YourProject\
├── fileStructure.md           # Complete project structure
├── Rustallcode.txt           # All Rust files (.rs) combined
├── JSallcode.txt             # All JavaScript files (.js) combined  
├── Pythonallcode.txt         # All Python files (.py) combined
├── HTMLallcode.txt           # All HTML files (.html) combined
├── CSSallcode.txt            # All CSS files (.css) combined
├── TOMLallcode.txt           # Configuration files (.toml)
├── JSONallcode.txt           # JSON files (.json)
└── YAMLallcode.txt           # YAML files (.yml, .yaml)
```

**Each output file includes:**
- Clear file headers with original paths
- Complete source code with formatting preserved
- Logical separation between different files
- Easy-to-read structure for analysis and AI usage

## System Requirements

- **Operating System:** Windows 10/11 (64-bit recommended)
- **Permissions:** Administrator rights for installation only
- **Storage:** Minimal disk space (< 10MB)
- **Memory:** Efficient processing even for large projects
- **Dependencies:** None - fully self-contained

## Uninstall

**Complete Removal:**
1. Go to **Settings** → **Apps** → **Summific**
2. Click **"Uninstall"**
3. Confirm removal

The uninstaller cleanly removes all files, registry entries, and context menu integration.

---

# Summific v0.1.0 - Инструмент для объединения кода

**Summific** — это профессиональное настольное приложение для Windows, предназначенное для оптимизации анализа кода и управления проектами. Оно интеллектуально объединяет все исходные файлы кода из любой директории в организованные читаемые текстовые файлы, что идеально подходит для ревью кода, документации, анализа, архивирования и использования в системах искусственного интеллекта.

## Что такое Summific?

Summific решает распространённую проблему анализа или ревью больших кодовых баз. Вместо открытия десятков файлов по отдельности, Summific автоматически:

- **Сканирует** весь проект рекурсивно
- **Определяет** исходные файлы более чем на 20 языках программирования
- **Объединяет** файлы по типам в организованные выходные файлы
- **Сохраняет** оригинальную структуру и форматирование
- **Фильтрует** ненужные файлы (бинарные, зависимости, артефакты сборки)

## Основные преимущества

**Для разработчиков:**
- Быстрый обзор проекта и анализ кода
- Упрощение процесса код-ревью
- Подготовка документации
- Эффективное архивирование кода

**Для команд:**
- Стандартизированный формат ревью
- Упрощённая передача знаний
- Последовательная документация
- Лёгкий обмен кодом

**Для анализа:**
- Идеальный формат для инструментов анализа кода
- Организованная структура для автоматизированной обработки
- Чистый и читаемый вывод для анализа

**Для интеграции с ИИ/ML:**
- Вывод Summific идеально подходит для передачи исходного кода в LLM (Large Language Models)
- Отличен для подготовки обучающих данных, дообучения и анализа на основе промптов
- Обеспечивает чистоту и единообразие входных данных для оптимального использования токенов
- Упрощает семантический поиск кода и генерацию эмбеддингов

## Установка

1. **Скачайте** пакет Summific
2. **Щёлкните правой кнопкой** на `install.bat`
3. Выберите **"Запуск от имени администратора"**
4. Подтвердите запуск в Windows
5. Подождите 10–15 секунд
6. **Готово!** Summific интегрирован в систему

## Как использовать Summific

**Быстрый старт через контекстное меню:**
1. Перейдите в директорию проекта
2. Щёлкните правой кнопкой на папке
3. Выберите **"Combine this folder with Summific"**

<img src="context_menu_screenshot.png" alt="Контекстное меню с интеграцией Summific" width="450">

**Альтернативные методы:**
- Через меню Пуск
- Через командную строку:  
```bash
file-harvest --directory "C:\path\to\your\project"
```

## Результаты работы

Summific создаёт организованный вывод в директории `%USERPROFILE%\Summific\[ProjectName]\`.

**Пример структуры:**
```
C:\Users\[ВашеИмя]\Summific\ВашПроект\
├── fileStructure.md          # Полная структура проекта
├── Rustallcode.txt           # Все файлы Rust (.rs)
├── JSallcode.txt             # Все файлы JavaScript (.js) 
├── Pythonallcode.txt         # Все файлы Python (.py)
├── HTMLallcode.txt           # Все файлы HTML (.html)
├── CSSallcode.txt            # Все файлы CSS (.css)
├── TOMLallcode.txt           # Файлы конфигураций (.toml)
├── JSONallcode.txt           # JSON файлы (.json)
└── YAMLallcode.txt           # YAML файлы (.yml, .yaml)
```

**Каждый файл содержит:**
- Заголовок с оригинальным путём
- Полный исходный код с сохранением форматирования
- Логическое разделение между файлами
- Чистая структура, готовая для анализа и использования в ИИ

## Требования к системе

- Windows 10/11 (рекомендуется 64-bit)
- Права администратора только при установке
- Минимальные требования к диску (<10MB)
- Эффективная работа даже с большими проектами
- Нет внешних зависимостей

## Удаление

1. Откройте **Параметры** → **Приложения** → **Summific**
2. Нажмите **"Удалить"**
3. Подтвердите удаление

Удаление проходит чисто: удаляются все файлы, записи в реестре и контекстное меню.

---

**Version:** 0.1.0  
**License:** MIT  
**Platform:** Windows 10/11  
**Support:** Open source project - check repository for updates