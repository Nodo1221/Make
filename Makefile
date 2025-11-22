.PHONY: clean all re debug release 

CFLAGS = -Wall

all: debug
re: clean all

debug: CFLAGS += -g -Wextra -Wpedantic
debug: hello

release: CFLAGS += -O3
release: hello

hello: main.cpp
	@# $< first dependency, $^ all dependencies, $@ target name
	$(CXX) $(CFLAGS) $< -o $@ 

clean:
	rm hello
