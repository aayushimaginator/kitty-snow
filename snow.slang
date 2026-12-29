#language slang 2026
import kitty_custom_shader_types;

static const float SWIRL = 0.0;

float hash(float2 p) {
    return frac(sin(dot(p, float2(127.1, 311.7))) * 43758.5453);
}

public float4 fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    float dark = 1.0 - smoothstep(0.02, 0.12, dot(color.rgb, float3(0.333)));
    if (dark <= 0.001) return color;

    float2 size = float2(d.viewport_size_pixels);
    float time = d.wrapped_time(3600);
    float snow = 0.0;
    for (int i = 1; i <= 3; i++) {
        float n = float(i);
        float cell = 30.0 + n * 20.0;
        float2 p = t.pos * size;
        float2 away = p - d.mouse_pos.xy * size;
        float gap = max(length(away), 1.0);
        p -= float2(-away.y, away.x) / gap * SWIRL * (1.0 - smoothstep(0.0, 150.0, gap));
        p.y += time * (15.0 + n * 12.0);
        p.x += sin(time * 0.5 + n) * 15.0;
        float2 id = floor(p / cell);
        if (hash(id + 3.0) <= 0.7) continue;
        float2 off = float2(hash(id), hash(id + 7.0)) * 0.6 + 0.2;
        float dist = length(frac(p / cell) - off) * cell;
        snow += saturate(1.0 - dist / (1.0 + n * 0.7));
    }
    float a = saturate(snow * 0.5) * dark;
    return float4(lerp(color.rgb, lerp(float3(1), d.cursor_color.rgb, 0.5), a), color.a);
}
