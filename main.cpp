#include <iostream>
#include <vector>
#include <string>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include "fractal_ispc.h"

#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "stb_image_write.h"

int main(int argc, char **argv)
{
    int width = 1024;
    int height = 1024;
    int power = 5;
    const char *outname = "out.png";
    int maxIter = 150;

    if (argc >= 2)
        power = atoi(argv[1]);
    if (argc >= 3)
        outname = argv[2];

    if (power <= 0)
        power = 5;

    std::cout << "Newton fractal: " << width << "x" << height << " n=" << power << " maxIter=" << maxIter << std::endl;

    float xmin = -1.5f, xmax = 1.5f, ymin = -1.5f, ymax = 1.5f;

    std::vector<unsigned char> rgba((size_t)width * height * 4);

    ispc::newton_fractal(width, height, power, maxIter, xmin, xmax, ymin, ymax, 1e-6f, rgba.data());

    int stride_in_bytes = width * 4;
    if (stbi_write_png(outname, width, height, 4, rgba.data(), stride_in_bytes))
    {
        std::cout << "Wrote: " << outname << std::endl;
    }
    else
    {
        std::cerr << "Failed to write PNG\n";
        return 1;
    }
    return 0;
}