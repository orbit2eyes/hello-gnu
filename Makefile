# Compiler and flags
CC := gcc
CFLAGS := -Wall -Iinclude -MMD -MP

# Directories
SRC_DIR := src
BUILD_DIR := build

# Source and object files
SRC := $(wildcard $(SRC_DIR)/*.c)
OBJ := $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRC))
DEP := $(OBJ:.o=.d)

# Git commit tracking
LAST_COMMIT := $(shell cat .last_commit 2>/dev/null)
CURRENT_COMMIT := $(shell git rev-parse HEAD)

# Default target
app: version.h $(OBJ)
	$(CC) $(CFLAGS) -o $@ $(OBJ)

# Pattern rule to compile .c → .o
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c version.h
	$(CC) $(CFLAGS) -c $< -o $@

# Conditional version.h generation
ifeq ($(LAST_COMMIT),$(CURRENT_COMMIT))
version.h:
	@echo "version.h is up to date."
else
version.h:
	@echo $(CURRENT_COMMIT) > .last_commit
	@echo "#ifndef VERSION_H" > version.h
	@echo "#define VERSION_H" >> version.h
	@echo "#define BUILD_COMMIT \"$(shell git rev-parse --short HEAD)\"" >> version.h
	@echo "#define BUILD_TIME \"$(shell date '+%Y-%m-%d %H:%M:%S')\"" >> version.h
	@echo "#endif" >> version.h
endif

# Dependency inclusion
-include $(DEP)

# Clean build artifacts
clean:
	rm -f $(BUILD_DIR)/*.o $(BUILD_DIR)/*.d app version.h .last_commit

# Run and verify output
test: app
	@echo "Running app..."
	@./app | grep "Greetings"
	@echo "✔ Output verified"

# Install binary
install: app
	sudo cp app /usr/local/bin/hellognu

# Dummy target to force rebuilds
FORCE:
