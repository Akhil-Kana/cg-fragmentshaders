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
    vec4 clr = texture(image, model_uv);
    float reb = round(clr.x * 4.0) / 4.0;
    float geen = round(clr.y * 4.0) / 4.0;
    float blube = round(clr.z * 4.0) / 4.0;
    FragColor = vec4(reb, geen, blube, clr.w);
}
