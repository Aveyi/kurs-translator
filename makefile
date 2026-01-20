# Компилятор
CC = gcc

# Имя исполняемого файла
TARGET = translator

# Файлы, которые нужно сгенерировать
LEX_OUT = lex.yy.c
BISON_OUT_H = parser.tab.h
BISON_OUT_C = parser.tab.c
OUTPUT = output.py

# Основная цель по умолчанию
all: $(TARGET)

# Сборка финального исполняемого файла
$(TARGET): lex.yy.c parser.tab.c
	$(CC) -o $(TARGET) lex.yy.c parser.tab.c

# Генерация lex.yy.c из lexer.l
lex.yy.c: lexer.l parser.tab.h
	flex lexer.l

# Генерация parser.tab.h и parser.tab.c из parser.y
parser.tab.h parser.tab.c: parser.y
	bison -d -v parser.y

# Очистка сгенерированных файлов
clean:
	rm -f $(LEX_OUT) $(BISON_OUT_H) $(BISON_OUT_C) $(OUTPUT) $(TARGET)

# Пересборка с очисткой
rebuild: clean all

# Псевдоцели
.PHONY: all clean rebuild