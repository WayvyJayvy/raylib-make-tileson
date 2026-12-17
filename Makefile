CXX := g++
RAYLIB_DIR := raylib
OUTPUT_DIR := build
SRC_DIR := src

CXXFLAGS ?= -std=c++17 -Wall -Wextra -I$(RAYLIB_DIR) -Iinclude
LDLIBS := -L$(RAYLIB_DIR) -lraylib -lGL -lm -lpthread -ldl -lrt -lX11

RELEASE_OUTPUT_DIR := $(OUTPUT_DIR)/release
RELEASE_OUTPUT := $(RELEASE_OUTPUT_DIR)/ProgramRelease

DEBUG_OUTPUT_DIR := $(OUTPUT_DIR)/debug
DEBUG_OUTPUT := $(DEBUG_OUTPUT_DIR)/debugOutput

SOURCES := $(SRC_DIR)/main.cpp \
           $(filter-out $(SRC_DIR)/main.cpp,$(wildcard $(SRC_DIR)/*.cpp))

.PHONY: all help release debug clean

all: help

help:
	@echo "Available targets:"
	@echo "  make help       Show this help"
	@echo "  make release    Build the project [Release]"
	@echo "  make debug      Build the project [Debug]"
	@echo "  make clean      Cleanup Files"

release: $(RELEASE_OUTPUT)

$(RELEASE_OUTPUT): $(SOURCES)
	mkdir -p $(RELEASE_OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $(SOURCES) -o $@ $(LDLIBS)

debug: $(DEBUG_OUTPUT)

$(DEBUG_OUTPUT): $(SOURCES)
	mkdir -p $(DEBUG_OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $(SOURCES) -o $@ $(LDLIBS)

clean:
	rm -rf $(OUTPUT_DIR)







