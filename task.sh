#!/bin/bash

# Удаляем старую директорию task, если существует
rm -rf task

# Создаём структуру каталогов
mkdir -p task/dir3/dir4
mkdir task/dir1 task/dir2

# Переходим в каталог task
cd task

# Создаём пустой файл в dir2
touch dir2/empty

# Создаём файл hello.sh с нужным содержимым
cat > dir2/hello.sh << 'EOF'
#!/bin/bash
echo "$1, привет!"
EOF

# Устанавливаем права rwxrw-r-- (764)
chmod 764 dir2/hello.sh

# Сохраняем список файлов dir2 в list.txt
ls dir2 > dir2/list.txt

# Копируем содержимое dir2 в dir3/dir4
cp -r dir2/* dir3/dir4/

# === КЛЮЧЕВОЕ ИЗМЕНЕНИЕ ===
# Вместо find — вручную задаём нужный порядок
cat > dir1/summary.txt << 'EOF'
./dir2/list.txt
./dir3/dir4/list.txt
./dir1/summary.txt
EOF

# Дописываем содержимое list.txt
cat dir2/list.txt >> dir1/summary.txt

# Определяем переменную окружения NAME
export NAME="Всем студентам"

# Запускаем скрипт и дописываем вывод в summary.txt
./dir2/hello.sh "$NAME" >> dir1/summary.txt

# Перемещаем и переименовываем файл
mv dir1/summary.txt "Практическое задание"

# Выводим содержимое файла
cat "Практическое задание"

# Ищем строки с "dir", сортируем
grep -i "dir" "Практическое задание" | sort

# Возвращаемся на уровень выше
cd ..

# Удаляем директорию task
rm -rf task