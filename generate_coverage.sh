#!/bin/bash

# Скрипт для генерации HTML отчета о покрытии кода

echo "Генерация отчета о покрытии кода..."

# Проверка наличия gcovr
if ! command -v gcovr > /dev/null 2>&1; then
    echo "ОШИБКА: gcovr не установлен."
    echo ""
    echo "Установите gcovr:"
    echo "  macOS: brew install gcovr"
    echo "  Ubuntu/Debian: sudo apt-get install gcovr"
    echo "  Fedora: sudo dnf install gcovr"
    echo "  или через pip: pip install gcovr"
    exit 1
fi

# Компиляция тестов с coverage
echo "Компиляция тестов с поддержкой coverage..."
make tests-coverage

if [ $? -ne 0 ]; then
    echo "ОШИБКА: Не удалось скомпилировать тесты с coverage"
    exit 1
fi

# Запуск тестов
echo "Запуск тестов для сбора данных о покрытии..."
./tests-coverage > /dev/null 2>&1

# Создание директории для отчетов
mkdir -p coverage

# Генерация HTML отчета (исключаем database.cpp и serializer.cpp)
echo "Генерация HTML отчета о покрытии кода..."
gcovr --html-details coverage/report.html --exclude-unreachable-branches --exclude "database.cpp" --exclude "serializer.cpp" --print-summary

# Генерация текстового отчета (исключаем database.cpp и serializer.cpp)
echo "Генерация текстового отчета..."
gcovr -r . --exclude-unreachable-branches --exclude "database.cpp" --exclude "serializer.cpp" > coverage/summary.txt

echo ""
echo "HTML отчет о покрытии кода создан: coverage/report.html"
echo "Текстовый отчет создан: coverage/summary.txt"
echo ""
echo "Откройте отчет в браузере:"
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "  open coverage/report.html"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "  xdg-open coverage/report.html"
else
    echo "  Откройте файл coverage/report.html в браузере"
fi

