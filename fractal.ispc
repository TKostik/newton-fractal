export void newton_fractal(uniform int width,
                          uniform int height,
                          uniform int power,
                          uniform int maxIter,
                          uniform float xmin,
                          uniform float xmax,
                          uniform float ymin,
                          uniform float ymax,
                          uniform float tol,
                          uniform unsigned int8 rgba[]) {
    uniform int N = width * height;

    foreach (ii = 0 ... N) {
        int x = ii % width;
        int y = ii / width;

        float u = (width > 1) ? (float)x / (float)(width - 1) : 0.5f;
        float v = (height > 1) ? (float)y / (float)(height - 1) : 0.5f;
        float zx = xmin + u * (xmax - xmin);
        float zy = ymin + v * (ymax - ymin);

        float re = zx;
        float im = zy;

        int iter = 0;
        int root_index = -1;

        for (iter = 0; iter < maxIter; ++iter) {
            float pr_re = 1.0f;
            float pr_im = 0.0f;
            float tmp_re = re;
            float tmp_im = im;

            for (int k = 0; k < power; ++k) {
                float new_re = pr_re * tmp_re - pr_im * tmp_im;
                float new_im = pr_re * tmp_im + pr_im * tmp_re;
                pr_re = new_re;
                pr_im = new_im;
            }

            float prm_re = 1.0f;
            float prm_im = 0.0f;
            if (power > 1) {
                for (int k = 0; k < power - 1; ++k) {
                    float new_re = prm_re * tmp_re - prm_im * tmp_im;
                    float new_im = prm_re * tmp_im + prm_im * tmp_re;
                    prm_re = new_re;
                    prm_im = new_im;
                }
            } else {
                prm_re = 1.0f;
                prm_im = 0.0f;
            }

            float fr = pr_re - 1.0f;
            float fi = pr_im;

            float fpr = (float)power * prm_re;
            float fpi = (float)power * prm_im;

            float denom = fpr * fpr + fpi * fpi;
            if (denom < 1e-10f) break;

            float quot_re = (fr * fpr + fi * fpi) / denom;
            float quot_im = (fi * fpr - fr * fpi) / denom;

            re = re - quot_re;
            im = im - quot_im;

            float dist_sq = quot_re * quot_re + quot_im * quot_im;
            if (dist_sq < tol * tol) {
                root_index = iter;
                break;
            }
        }

        int idx = 4 * ii;
        if (root_index >= 0) {
            float angle = atan2(im, re);
            
            float hue = (angle + 3.14159265f) / (2.0f * 3.14159265f);
            
            float saturation = 1.0f;
            
            float value = 1.0f - (float)iter / (float)maxIter;
            
            float h = hue * 6.0f;
            int h_i = (int)h;
            float f = h - (float)h_i;
            
            float p = value * (1.0f - saturation);
            float q = value * (1.0f - saturation * f);
            float t = value * (1.0f - saturation * (1.0f - f));
            
            float r, g, b;
            switch (h_i % 6) {
                case 0: r = value; g = t;     b = p;     break;
                case 1: r = q;     g = value; b = p;     break;
                case 2: r = p;     g = value; b = t;     break;
                case 3: r = p;     g = q;     b = value; break;
                case 4: r = t;     g = p;     b = value; break;
                case 5: r = value; g = p;     b = q;     break;
                default: r = 0; g = 0; b = 0; break;
            }
            
            rgba[idx]   = (unsigned int8)(r * 255.0f);
            rgba[idx+1] = (unsigned int8)(g * 255.0f);
            rgba[idx+2] = (unsigned int8)(b * 255.0f);
        } else {
            rgba[idx] = 0;
            rgba[idx+1] = 0;
            rgba[idx+2] = 0;
        }
        rgba[idx+3] = 255;
    }
}