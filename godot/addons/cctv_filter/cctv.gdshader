shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_linear;

group_uniforms lens;
uniform float distortion : hint_range(0.0, 1.0) = 0.15;
uniform float pixel_size : hint_range(1.0, 12.0) = 3.0;
uniform float vignette : hint_range(0.0, 1.5) = 0.9;

group_uniforms look;
// Adaptación PINOCCHIO: mantener la misma lente con IR apagado.
uniform bool ir_enabled = true;
uniform vec3 tint : source_color = vec3(0.4, 1.0, 0.5);
uniform float noise_amount : hint_range(0.0, 0.5) = 0.12;
uniform float scanline_strength : hint_range(0.0, 0.5) = 0.1;
uniform float brightness : hint_range(0.5, 3.0) = 1.0;

group_uniforms glitch;
uniform float glitch_amount : hint_range(0.0, 0.2) = 0.03;
uniform float glitch_chance : hint_range(0.0, 0.2) = 0.005;

float rand(vec2 co) {
	return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = UV * 2.0 - 1.0;
	uv *= (1.0 + distortion * dot(uv, uv)) / (1.0 + 2.0 * distortion);
	uv = clamp(uv * 0.5 + 0.5, 0.0, 1.0);

	vec2 res = (1.0 / SCREEN_PIXEL_SIZE) / pixel_size;
	// Adaptación PINOCCHIO: a 1.0 se conserva la resolución original de CCTV.
	// Evitar una segunda cuantización cuando se activa IR.
	if (pixel_size > 1.0) {
		uv = (floor(uv * res) + 0.5) / res;
	}

	// El encuadre óptico es idéntico en ambos modos.
	if (ir_enabled) {
		float band = step(1.0 - glitch_chance, rand(vec2(floor(TIME * 8.0), floor(uv.y * 40.0))));
		uv.x = clamp(uv.x + band * glitch_amount, 0.0, 1.0);

		vec3 col = texture(screen_tex, uv).rgb;
		float g = dot(col, vec3(0.299, 0.587, 0.114));
		col = vec3(g) * tint * brightness;

		col += (rand(uv + fract(TIME)) - 0.5) * noise_amount;
		col *= (1.0 - scanline_strength) + scanline_strength * sin(uv.y * res.y * 3.14159);

		vec2 d = UV - 0.5;
		col *= 1.0 - vignette * dot(d, d);
		COLOR = vec4(col, 1.0);
	} else {
		// CCTV normal: lente común sin aclarar ni desaturar la escena.
		COLOR = vec4(texture(screen_tex, uv).rgb, 1.0);
	}
}
