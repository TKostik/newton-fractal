CXX = g++
ISPC = ispc
CXXFLAGS = -O3 -std=c++11
ISPCFLAGS = --target=neon-i32x4 --arch=aarch64

all: newton

fractal.o fractal_ispc.h: fractal.ispc
	$(ISPC) $(ISPCFLAGS) fractal.ispc -o fractal.o -h fractal_ispc.h

newton: main.cpp fractal.o fractal_ispc.h
	$(CXX) $(CXXFLAGS) main.cpp fractal.o -o newton

clean:
	rm -f newton fractal.o fractal_ispc.h
