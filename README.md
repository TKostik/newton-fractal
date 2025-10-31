# Newton Fractal Visualization

## Requirements

This project requires the following tools and libraries:

### Intel ISPC Compiler

### C++ Compiler

### stb_image_write.h
This is a library for writing PNG files. It must be downloaded before building.

**Download:**
```bash
curl -O https://raw.githubusercontent.com/nothings/stb/master/stb_image_write.h
```

Place the file in the same directory as `main.cpp` and `fractal.ispc`.

## Building

### macOS/Linux
```bash
make
```

## Running

### Basic Usage
```bash
./newton [power] [output_filename]
```

### Parameters
- **power** (optional): The exponent n in z^n - 1 = 0 (default: 5)
- **output_filename** (optional): Output PNG filename (default: out.png)

## Cleaning Up

Remove all generated files (executable, object files, and PNG images):
```bash
make clean
```
