# C-Flood Makefile
# Cross-platform HTTP/HTTPS stress testing tool

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -O2
LDFLAGS = 

# Detect OS
UNAME_S := $(shell uname -s)

# Platform-specific settings
ifeq ($(UNAME_S),Linux)
    # Linux-specific flags
    LDFLAGS += -lssl -lcrypto -lpthread
    EXECUTABLE = cflood
    RM = rm -f
endif

ifeq ($(OS),Windows_NT)
    # Windows-specific flags
    LDFLAGS += -lssl -lcrypto -lws2_32 -lcrypt32 -static
    EXECUTABLE = cflood.exe
    RM = del /Q
else
    # Fallback for Windows detection
    ifneq ($(shell uname -o),Cygwin)
        ifeq ($(shell uname -s),)
            LDFLAGS += -lssl -lcrypto -lws2_32 -lcrypt32 -static
            EXECUTABLE = cflood.exe
            RM = del /Q
        endif
    endif
endif

# Source files
SOURCES = cflood.c
OBJECTS = $(SOURCES:.c=.o)

# Default target
.PHONY: all
all: $(EXECUTABLE)

# Build executable
$(EXECUTABLE): $(OBJECTS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)
	@echo "Build complete: $@"

# Compile source files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build artifacts
.PHONY: clean
clean:
	$(RM) $(OBJECTS) $(EXECUTABLE)
	@echo "Clean complete"

# Rebuild
.PHONY: rebuild
rebuild: clean all

# Help target
.PHONY: help
help:
	@echo "C-Flood Makefile Targets:"
	@echo "  make all      - Build the executable (default)"
	@echo "  make clean    - Remove build artifacts"
	@echo "  make rebuild  - Clean and rebuild"
	@echo "  make help     - Show this help message"

.PHONY: install
install: $(EXECUTABLE)
	@echo "Installing $(EXECUTABLE) to /usr/local/bin (may require sudo)"
ifdef DESTDIR
	install -D $(EXECUTABLE) $(DESTDIR)/$(EXECUTABLE)
else
	install $(EXECUTABLE) /usr/local/bin/$(EXECUTABLE)
endif

.PHONY: uninstall
uninstall:
	@echo "Removing $(EXECUTABLE) from /usr/local/bin (may require sudo)"
ifdef DESTDIR
	$(RM) $(DESTDIR)/$(EXECUTABLE)
else
	$(RM) /usr/local/bin/$(EXECUTABLE)
endif
