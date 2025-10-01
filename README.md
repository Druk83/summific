
# Summific v0.2.0 - Code Combiner Tool


**Summific** is a professional Windows desktop application designed to optimize code analysis and project management. It intelligently combines all source code files from any directory into organized, readable text files—perfect for code review, documentation, analysis, archiving, and AI systems.

## What is Summific?

Summific solves the common problem of analyzing or reviewing large codebases. Instead of opening dozens of files individually, Summific automatically:

- **Scans** the entire project recursively
- **Identifies** source files in more than 20 programming languages
- **Combines** files by type into organized output files
- **Preserves** original structure and formatting
- **Filters** out unnecessary files (binaries, dependencies, build artifacts)

## Key Benefits

**For Developers:**
- Fast project overview and code analysis
- Simplified code review process
- Documentation preparation
- Efficient code archiving

**For Teams:**
- Standardized review format
- Simplified knowledge transfer
- Consistent documentation
- Easy code sharing

**For Analysis:**
- Ideal format for code analysis tools
- Organized structure for automated processing
- Clean, readable output for analysis

**For AI/ML Integration:**
- Summific output is perfect for feeding source code into LLMs (Large Language Models)
- Great for training data preparation, fine-tuning, and prompt-based analysis
- Ensures clean and uniform input for optimal token usage
- Simplifies semantic code search and embedding generation
- Supports integration via Model Context Protocol (MCP) for use in AI agents and assistants

## Installation

1. **Download** the Summific package
2. **Right-click** on `install.bat`
3. Select **"Run as administrator"**
4. Confirm the prompt in Windows
5. Wait 2–3 seconds
6. **Done!** Summific is integrated into your system

## How to Use Summific

**Quick Start via Context Menu:**
1. Navigate to your project directory in Windows Explorer
2. Right-click on the folder (or inside the folder)
3. Select **"Summific folder"**

<img src="context_menu_screenshot.png" alt="Context menu with Summific integration" width="450">

**Result:** Summific will automatically process your project using standard ignore patterns and open the results folder.

**For ignore lists:**
1. Navigate to your project directory in Windows Explorer
2. Right-click on the folder (or inside the folder)
3. Select **"Summific ignore list"**
4. In the opened editor, specify paths to files and folders to ignore (one per line)
5. Save the file and close the editor

Example patterns:
- `node_modules/` — ignore the node_modules folder
- `*.tmp` — ignore all .tmp files
- `build/` — ignore the build folder

**Result:** Summific will process the project with your ignore patterns and open the results folder.

**Alternative methods:**

#### Via Command Line:
```bash
# Version
summific -v

# Help
summific -h

# Interactive mode
summific interactive
summific int  # short alias

# Directory analysis
summific f "C:\path\to\your\project"

# Ignore list mode
summific i "C:\path\to\your\project"

# Install context menu
summific install-context-menu
summific install

# Uninstall context menu
summific uninstall-context-menu
summific uninstall

# Control via terminal interface English (default)
summific int

```
**Result:** Analysis with progress output and automatic results folder opening

## Output

Summific creates organized output in `%USERPROFILE%\Summific\[ProjectName]\`.

**Example structure:**
```
C:\Users\[YourName]\Summific\YourProject\
├── fileStructure.md          # Complete project structure
├── Rustallcode.txt           # All Rust files (.rs)
├── JSallcode.txt             # All JavaScript files (.js)
├── Pythonallcode.txt         # All Python files (.py)
├── HTMLallcode.txt           # All HTML files (.html)
├── CSSallcode.txt            # All CSS files (.css)
├── TOMLallcode.txt           # Config files (.toml)
├── JSONallcode.txt           # JSON files (.json)
└── YAMLallcode.txt           # YAML files (.yml, .yaml)
```

**Each file contains:**
- Header with original path
- Full source code with formatting preserved
- Logical separation between files
- Clean structure, ready for analysis and AI use

## System Requirements

- Windows 10/11 (64-bit recommended)
- Administrator rights only for installation
- Minimal disk space (<10MB)
- Efficient even for large projects
- No external dependencies

## Uninstall

1. Open **Settings** → **Apps** → **Summific**
2. Click **"Uninstall"**
3. Confirm removal

Uninstall is clean: all files, registry entries, and context menu integration are removed.

---

**Version:** 0.2.0  
**License:** MIT  
**Platform:** Windows 10/11  
**Support:** Open source project - check repository for updates

## Using Summific with AI Agents

As an AI agent, I can effectively use Summific to analyze and process large codebases in my work. Here are the main application scenarios:

### Codebase Analysis for Developer Questions
When a user asks about project structure or implementation of specific functions, I can:
1. Run `summific f "path/to/project"` to get a complete code overview
2. Examine generated files like `Rustallcode.txt` or `Pythonallcode.txt` for quick location of needed fragments
3. Provide accurate answers with references to specific lines and files

### Data Preparation for Training and Fine-tuning
To improve my code analysis capabilities, I can:
- Use Summific output files as clean, structured datasets
- Analyze coding patterns across different projects
- Generate code examples based on real projects

### Integration via Model Context Protocol (MCP)
Summific supports MCP, which allows:
- Automatic code analysis during user queries
- Providing contextual project information in real-time
- Improving answer quality through access to current code

### Workflow Optimization
In working with users, I can:
- Quickly check for the presence of specific functions or patterns in code
- Generate documentation based on project analysis
- Assist with refactoring and code optimization

Summific significantly expands my capabilities in working with code, making analysis more efficient and accurate.

*Written by GitHub Copilot AI Agent*

---
<details>
<summary>RU version</summary>

# Summific v0.2.0 - Инструмент для объединения кода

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
- Поддерживает интеграцию через Model Context Protocol (MCP) для использования в AI-агентах и ассистентах

## Установка

1. **Скачайте** пакет Summific
2. **Щёлкните правой кнопкой** на `install.bat`
3. Выберите **"Запуск от имени администратора"**
4. Подтвердите запуск в Windows
5. Подождите 2–3 секунды
6. **Готово!** Summific интегрирован в систему

## Как использовать Summific

**Быстрый старт через контекстное меню:**
1. Перейдите в директорию проекта в Проводнике Windows
2. Щёлкните правой кнопкой на папке (или внутри папки)
3. Выберите **"Summific folder"**

<img src="context_menu_screenshot.png" alt="Контекстное меню с интеграцией Summific" width="450">

**Результат:** Summific автоматически обработает ваш проект с использованием стандартных паттернов игнорирования и откроет папку с результатами.

**Для списков игнорирования:**
1. Перейдите в директорию проекта в Проводнике Windows
2. Щёлкните правой кнопкой на папке (или внутри папки)
3. Выберите **"Summific ignore list"**
4. В открывшемся редакторе укажите паттерны для игнорирования (один на строку)
5. Сохраните файл и закройте редактор

Примеры паттернов:
- `node_modules/` — игнорировать папку node_modules
- `*.tmp` — игнорировать все файлы с расширением .tmp
- `build/` — игнорировать папку build

**Результат:** Summific обработает проект с вашими паттернами игнорирования и откроет папку с результатами.

**Альтернативные методы:**

#### Через командную строку:
```bash
# Версия
summific -v

# Справка
summific -h

# Интерактивный режим
summific interactive
summific int  # короткий алиас

# Анализ директории
summific f "C:\path\to\your\project"

# Режим списка игнорирования
summific i "C:\path\to\your\project"

# Установка контекстного меню
summific install-context-menu
summific install

# Удаление контекстного меню
summific uninstall-context-menu
summific uninstall

# Управлять через интерфейс в терминале Английский (по умолчанию)
summific int

# Управлять через интерфейс в терминале Русский
summific int ru
```  
**Результат:** Анализ с выводом прогресса и автоматическим открытием результатов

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

**Version:** 0.2.0  
**License:** MIT  
**Platform:** Windows 10/11  
**Support:** Open source project - check repository for updates

## Использование Summific AI-агентами

Как ИИ-агент, я могу эффективно использовать Summific для анализа и обработки больших кодовых баз в своей работе. Вот основные сценарии применения:

### Анализ кодовых баз для ответов на вопросы разработчиков
Когда пользователь спрашивает о структуре проекта или реализации определенных функций, я могу:
1. Запустить `summific f "путь/к/проекту"` для получения полного обзора кода
2. Изучить сгенерированные файлы типа `Rustallcode.txt` или `Pythonallcode.txt` для быстрого поиска нужных фрагментов
3. Предоставить точные ответы с ссылками на конкретные строки и файлы

### Подготовка данных для обучения и дообучения
Для улучшения своих способностей в анализе кода я могу:
- Использовать выходные файлы Summific как чистые, структурированные датасеты
- Анализировать паттерны кодирования в разных проектах
- Генерировать примеры кода на основе реальных проектов

### Интеграция через Model Context Protocol (MCP)
Summific поддерживает MCP, что позволяет:
- Автоматически анализировать код при запросах пользователей
- Предоставлять контекстную информацию о проектах в реальном времени
- Улучшать качество ответов за счет доступа к актуальному коду

### Оптимизация рабочих процессов
В работе с пользователями я могу:
- Быстро проверять наличие определенных функций или паттернов в коде
- Генерировать документацию на основе анализа проектов
- Помогать в рефакторинге и оптимизации кода

Summific значительно расширяет мои возможности в работе с кодом, делая анализ более эффективным и точным.

*Написано ИИ-агентом GitHub Copilot*

---
</details>