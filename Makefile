CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra
TARGET = main
SOURCES = main.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp database.cpp serializer.cpp
OBJECTS = $(SOURCES:.cpp=.o)

# Основная программа
$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Бенчмарк
benchmark: benchmark.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp
	$(CXX) $(CXXFLAGS) -o benchmark benchmark.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp

# Тесты (требуют Boost)
# Проверяем наличие Boost через pkg-config или используем стандартные пути Homebrew
BOOST_CFLAGS = $(shell pkg-config --cflags boost 2>/dev/null || echo "-I/opt/homebrew/include -I/usr/local/include")
BOOST_LDFLAGS = $(shell pkg-config --libs boost 2>/dev/null || echo "-L/opt/homebrew/lib -L/usr/local/lib -lboost_unit_test_framework")

tests: tests.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp
	@echo "Попытка компиляции тестов..."
	@if $(CXX) $(CXXFLAGS) $(BOOST_CFLAGS) -o tests tests.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp $(BOOST_LDFLAGS) 2>&1; then \
		echo "Тесты успешно скомпилированы!"; \
	else \
		echo ""; \
		echo "ОШИБКА: Не удалось скомпилировать тесты."; \
		echo "Установите Boost:"; \
		echo "  macOS: brew install boost"; \
		echo "  Ubuntu/Debian: sudo apt-get install libboost-test-dev"; \
		echo "  Fedora: sudo dnf install boost-devel"; \
		exit 1; \
	fi

# Компиляция с поддержкой coverage (для gcov)
COVERAGE_FLAGS = --coverage -fprofile-arcs -ftest-coverage

# Тесты с coverage
tests-coverage: tests.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp
	@echo "Компиляция тестов с поддержкой coverage..."
	@if $(CXX) $(CXXFLAGS) $(COVERAGE_FLAGS) $(BOOST_CFLAGS) -o tests-coverage tests.cpp array.cpp ForwardList.cpp DoubleList.cpp stack.cpp queue.cpp tree.cpp HashTable.cpp $(BOOST_LDFLAGS) 2>&1; then \
		echo "Тесты с coverage успешно скомпилированы!"; \
	else \
		echo ""; \
		echo "ОШИБКА: Не удалось скомпилировать тесты с coverage."; \
		echo "Установите Boost:"; \
		echo "  macOS: brew install boost"; \
		echo "  Ubuntu/Debian: sudo apt-get install libboost-test-dev"; \
		echo "  Fedora: sudo dnf install boost-devel"; \
		exit 1; \
	fi

# Генерация HTML отчета о покрытии кода
coverage-report: tests-coverage
	@./generate_coverage.sh

# Генерация HTML отчетов
html-report:
	@if [ -f "./generate_html_report.sh" ]; then \
		./generate_html_report.sh; \
	else \
		echo "⚠️  Скрипт generate_html_report.sh не найден"; \
	fi

clean:
	rm -f $(TARGET) benchmark tests tests-coverage $(OBJECTS)
	rm -f *.gcda *.gcno
	rm -rf reports/ coverage/

.PHONY: clean benchmark tests tests-coverage coverage-report html-report

