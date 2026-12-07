#version 330
#extension GL_ARB_separate_shader_objects : require

// CUSTOM CODE
#include <minecraft:emissive_utils.glsl>
// END CUSTOM CODE

#include <minecraft:dynamictransforms.glsl>

uniform sampler2D Sampler0;

layout(location = 0) in vec2 texCoord0;
layout(location = 1) in vec4 vertexColor;
// CUSTOM CODE
layout(location = 2) flat in int isBossbar;
// END CUSTOM CODE

layout(location = 0) out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor;
    // CUSTOM CODE
    float alpha = color.a * 255.0;
    if (color.a == 0.0) {
        discard;
    } else if (isBossbar == 1 && check_alpha(alpha, 1.0)) {
        if (color.rgb == vec3(0.0)) {
            discard;
        } else {
            color.a = 1.0;
        }
    }
    // END CUSTOM CODE
    fragColor = color * ColorModulator;
}