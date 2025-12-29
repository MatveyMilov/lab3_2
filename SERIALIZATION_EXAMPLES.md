# Примеры использования сериализации и десериализации

## 1. Использование через интерактивную программу

### Текстовая сериализация

```bash
# Запустить программу
./main

# Создать данные
> MPUSHTOEND arr1 value1
> MPUSHTOEND arr1 value2
> SPUSH stack1 item1

# Сохранить в текстовый файл
> SAVE_TEXT data.txt

# Загрузить из текстового файла
> LOAD_TEXT data.txt
```

### Бинарная сериализация

```bash
# Запустить программу
./main

# Создать данные
> MPUSHTOEND arr1 value1
> SPUSH stack1 item1

# Сохранить в бинарный файл
> SAVE_BINARY data.bin

# Загрузить из бинарного файла
> LOAD_BINARY data.bin
```

### Командная строка

```bash
# Сохранить в бинарный формат по умолчанию
./main --format binary --file database.bin

# Выполнить команду и сохранить
./main --query "MPUSHTOEND arr1 value1" --format binary --file data.bin
```

## 2. Использование через API (в коде)

### Сериализация отдельной структуры данных

#### Массив (текстовый формат)

```cpp
#include "serializer.h"
#include "array.h"
#include <fstream>

// Создание и заполнение массива
DynamicArray arr;
arr.setName("my_array");
arr.addToEnd("value1");
arr.addToEnd("value2");

// Сериализация в текстовый файл
ofstream out("array.txt");
Serializer::serializeArray(&arr, out, SerializationFormat::TEXT);
out.close();

// Десериализация
DynamicArray arr2;
arr2.setName("my_array");
ifstream in("array.txt");
Serializer::deserializeArray(&arr2, in, SerializationFormat::TEXT);
in.close();
```

#### Массив (бинарный формат)

```cpp
// Сериализация в бинарный файл
ofstream out("array.bin", ios::binary);
Serializer::serializeArray(&arr, out, SerializationFormat::BINARY);
out.close();

// Десериализация
DynamicArray arr2;
arr2.setName("my_array");
ifstream in("array.bin", ios::binary);
Serializer::deserializeArray(&arr2, in, SerializationFormat::BINARY);
in.close();
```

#### Односвязный список

```cpp
#include "ForwardList.h"

ForwardList list;
list.setName("my_list");
list.create("first");
list.addToEnd("second");

// Текстовый формат
ofstream out("list.txt");
Serializer::serializeForwardList(&list, out, SerializationFormat::TEXT);
out.close();

ifstream in("list.txt");
ForwardList list2;
list2.setName("my_list");
Serializer::deserializeForwardList(&list2, in, SerializationFormat::TEXT);
in.close();

// Бинарный формат
ofstream out_bin("list.bin", ios::binary);
Serializer::serializeForwardList(&list, out_bin, SerializationFormat::BINARY);
out_bin.close();

ifstream in_bin("list.bin", ios::binary);
ForwardList list3;
list3.setName("my_list");
Serializer::deserializeForwardList(&list3, in_bin, SerializationFormat::BINARY);
in_bin.close();
```

#### Стек

```cpp
#include "stack.h"

Stack stack;
stack.setName("my_stack");
stack.push("item1");
stack.push("item2");

// Текстовый формат
ofstream out("stack.txt");
Serializer::serializeStack(&stack, out, SerializationFormat::TEXT);
out.close();

ifstream in("stack.txt");
Stack stack2;
stack2.setName("my_stack");
Serializer::deserializeStack(&stack2, in, SerializationFormat::TEXT);
in.close();

// Бинарный формат
ofstream out_bin("stack.bin", ios::binary);
Serializer::serializeStack(&stack, out_bin, SerializationFormat::BINARY);
out_bin.close();
```

#### Очередь

```cpp
#include "queue.h"

Queue queue;
queue.setName("my_queue");
queue.enqueue("item1");
queue.enqueue("item2");

// Текстовый формат
ofstream out("queue.txt");
Serializer::serializeQueue(&queue, out, SerializationFormat::TEXT);
out.close();

// Бинарный формат
ofstream out_bin("queue.bin", ios::binary);
Serializer::serializeQueue(&queue, out_bin, SerializationFormat::BINARY);
out_bin.close();
```

#### Красно-черное дерево

```cpp
#include "tree.h"

RBTree tree;
tree.setName("my_tree");
tree.insert(10);
tree.insert(20);
tree.insert(5);

// Текстовый формат
ofstream out("tree.txt");
Serializer::serializeTree(&tree, out, SerializationFormat::TEXT);
out.close();

// Бинарный формат
ofstream out_bin("tree.bin", ios::binary);
Serializer::serializeTree(&tree, out_bin, SerializationFormat::BINARY);
out_bin.close();
```

#### Хеш-таблица (цепочки)

```cpp
#include "HashTable.h"

ChainHashTable cht;
cht.setName("my_cht");
cht.insert("key1", "value1");
cht.insert("key2", "value2");

// Текстовый формат
ofstream out("cht.txt");
Serializer::serializeChainHashTable(&cht, out, SerializationFormat::TEXT);
out.close();

// Бинарный формат
ofstream out_bin("cht.bin", ios::binary);
Serializer::serializeChainHashTable(&cht, out_bin, SerializationFormat::BINARY);
out_bin.close();
```

#### Хеш-таблица (открытая адресация)

```cpp
OpenHashTable oht;
oht.setName("my_oht");
oht.insert("key1", "value1");
oht.insert("key2", "value2");

// Текстовый формат
ofstream out("oht.txt");
Serializer::serializeOpenHashTable(&oht, out, SerializationFormat::TEXT);
out.close();

// Бинарный формат
ofstream out_bin("oht.bin", ios::binary);
Serializer::serializeOpenHashTable(&oht, out_bin, SerializationFormat::BINARY);
out_bin.close();
```

### Сериализация всей базы данных

```cpp
#include "database.h"
#include "serializer.h"

Database db;
db.init();

// Добавить данные
db.processCommand("MPUSHTOEND arr1 value1");
db.processCommand("SPUSH stack1 item1");
db.processCommand("QPUSH queue1 item1");

// Сохранить всю базу в текстовый формат
Serializer::serializeDatabase(&db, "database.txt", SerializationFormat::TEXT);

// Сохранить всю базу в бинарный формат
Serializer::serializeDatabase(&db, "database.bin", SerializationFormat::BINARY);

// Загрузить базу из текстового файла
Database db2;
db2.init();
Serializer::deserializeDatabase(&db2, "database.txt", SerializationFormat::TEXT);

// Загрузить базу из бинарного файла
Database db3;
db3.init();
Serializer::deserializeDatabase(&db3, "database.bin", SerializationFormat::BINARY);

db.destroy();
db2.destroy();
db3.destroy();
```

## 3. Различия между форматами

### Текстовый формат (TEXT)
- **Преимущества:**
  - Читаемый человеком
  - Легко отлаживать
  - Можно редактировать вручную
- **Недостатки:**
  - Больший размер файла
  - Медленнее при чтении/записи
- **Использование:** Для отладки, конфигураций, небольших данных

### Бинарный формат (BINARY)
- **Преимущества:**
  - Компактный размер
  - Быстрее при чтении/записи
  - Эффективнее для больших данных
- **Недостатки:**
  - Нечитаемый человеком
  - Сложнее отлаживать
- **Использование:** Для продакшена, больших объемов данных, производительности

## 4. Пример полной программы

```cpp
#include <iostream>
#include <fstream>
#include "array.h"
#include "serializer.h"

using namespace std;

int main() {
    // Создание массива
    DynamicArray arr;
    arr.setName("test_array");
    arr.addToEnd("Hello");
    arr.addToEnd("World");
    arr.addToEnd("Test");
    
    // Сериализация в текстовый формат
    {
        ofstream out("array_text.txt");
        if (Serializer::serializeArray(&arr, out, SerializationFormat::TEXT)) {
            cout << "Массив сохранен в текстовый файл" << endl;
        }
        out.close();
    }
    
    // Сериализация в бинарный формат
    {
        ofstream out("array_bin.bin", ios::binary);
        if (Serializer::serializeArray(&arr, out, SerializationFormat::BINARY)) {
            cout << "Массив сохранен в бинарный файл" << endl;
        }
        out.close();
    }
    
    // Десериализация из текстового файла
    {
        DynamicArray arr2;
        arr2.setName("test_array");
        ifstream in("array_text.txt");
        if (Serializer::deserializeArray(&arr2, in, SerializationFormat::TEXT)) {
            cout << "Массив загружен из текстового файла" << endl;
            cout << "Длина: " << arr2.getLength() << endl;
            for (int i = 0; i < arr2.getLength(); i++) {
                cout << "  [" << i << "] = " << arr2.getElement(i) << endl;
            }
        }
        in.close();
    }
    
    // Десериализация из бинарного файла
    {
        DynamicArray arr3;
        arr3.setName("test_array");
        ifstream in("array_bin.bin", ios::binary);
        if (Serializer::deserializeArray(&arr3, in, SerializationFormat::BINARY)) {
            cout << "Массив загружен из бинарного файла" << endl;
            cout << "Длина: " << arr3.getLength() << endl;
            for (int i = 0; i < arr3.getLength(); i++) {
                cout << "  [" << i << "] = " << arr3.getElement(i) << endl;
            }
        }
        in.close();
    }
    
    return 0;
}
```

## 5. Обработка ошибок

Все функции сериализации возвращают `bool`:
- `true` - успешно
- `false` - ошибка

```cpp
ifstream in("data.bin", ios::binary);
if (!in.is_open()) {
    cerr << "Ошибка открытия файла" << endl;
    return;
}

DynamicArray arr;
arr.setName("test");
if (!Serializer::deserializeArray(&arr, in, SerializationFormat::BINARY)) {
    cerr << "Ошибка десериализации" << endl;
    return;
}

cout << "Успешно загружено!" << endl;
```

## 6. Доступные функции сериализации

Для каждой структуры данных есть две функции:

| Структура | Сериализация | Десериализация |
|-----------|--------------|----------------|
| DynamicArray | `serializeArray` | `deserializeArray` |
| ForwardList | `serializeForwardList` | `deserializeForwardList` |
| DoubleList | `serializeDoubleList` | `deserializeDoubleList` |
| Stack | `serializeStack` | `deserializeStack` |
| Queue | `serializeQueue` | `deserializeQueue` |
| RBTree | `serializeTree` | `deserializeTree` |
| ChainHashTable | `serializeChainHashTable` | `deserializeChainHashTable` |
| OpenHashTable | `serializeOpenHashTable` | `deserializeOpenHashTable` |
| Database | `serializeDatabase` | `deserializeDatabase` |

Все функции принимают параметр `SerializationFormat format`, который может быть:
- `SerializationFormat::TEXT` - текстовый формат
- `SerializationFormat::BINARY` - бинарный формат

# Создать данные и сохранить в бинарный формат
./main --query "MPUSHTOEND arr1 value1" --format binary --file data.bin

# Загрузить данные
./main --file data.bin --format binary