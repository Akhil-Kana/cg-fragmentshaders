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
    vec2 tex_cord = (model_uv * 2.0) - 1.0;
    float theta = atan(tex_cord.y, tex_cord.x);
    float radius = pow(length(tex_cord), 1.5);
    vec2 fih = vec2(radius * cos(theta), radius * sin(theta));
    vec2 final = (fih + 1.0) * 0.5;
    FragColor = texture(image, final);
}
