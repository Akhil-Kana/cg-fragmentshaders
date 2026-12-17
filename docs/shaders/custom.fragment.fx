#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec2 uv = model_uv;
    vec2 tex_cord = uv - 0.5;
    float curvature = 0.25;
    vec2 curved = tex_cord * (1.0 + curvature * dot(tex_cord, tex_cord));
    curved *= 0.95;
    uv = curved + 0.5;

    float cord_off = 0.008;
    float reb = texture(image, uv + vec2(cord_off, 0.0)).r;
    float geen = texture(image, uv).g;
    float blube = texture(image, uv - vec2(cord_off, 0.0)).b;
    vec3 clr = vec3(reb, geen, blube);

    vec2 tex_size = vec2(textureSize(image, 0));
    float scanline_freq = tex_size.y * 0.5;
    float scanline = 0.85 + 0.15 * sin(uv.y * scanline_freq);
    clr *= scanline;

    vec2 vigUV = model_uv * (1.0 - model_uv.yx); //vignette
    float vig = vigUV.x * vigUV.y * 20.0;
    vig = clamp(vig, 0.0, 1.0);
    vig = pow(vig, 0.55);
    clr *= vig;

    clr = (clr - 0.5) * 1.2 + 0.5;
    clr *= vec3(1.05, 1.0, 1.05);

    if (model_uv.x < 0.0 || model_uv.x > 1.0 || model_uv.y < 0.0 || model_uv.y > 1.0){
        clr = vec3(0.0);
    }
    FragColor = vec4(clr, 1.0);
}
