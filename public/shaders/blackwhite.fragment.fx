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
    vec4 base_clr = texture(image, model_uv);
    float lumi = (0.299 * base_clr.x) + (0.567 * base_clr.y) + (0.114 * base_clr.z);
    FragColor = vec4(lumi, lumi, lumi, 1.0);
}
