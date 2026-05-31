CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -g -Iinclude
LIBS = -lcurl -lsqlite3 -ljansson
TARGET = bin/shellter
SRCS = src/main.c src/repl.c src/parser.c src/executor.c src/ai.c
OBJS = $(SRCS:.c=.o)

all: $(TARGET)

$(TARGET): $(OBJS)
	@mkdir -p bin
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS) $(LIBS)
	@echo "✓ Build successful! Run with: ./bin/shellter"

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)
	@echo "✓ Cleaned up"

rebuild: clean all

install: $(TARGET)
	cp $(TARGET) /usr/local/bin/shellter
	@echo "✓ Installed to /usr/local/bin/shellter"

.PHONY: all clean rebuild install
