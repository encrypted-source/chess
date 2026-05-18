.PHONY: build run all clean

build:
	cmake -G Ninja -S . -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_C_COMPILER=clang
	cmake --build build

run:
	./build/bin/main

all: build run

clean:
	rm -rf build