// Hyper Cobalt: a very dim, slow background for Ghostty (custom-shader).
//
// Faint streets on a wide grid; now and then a light runs along one of them, blue
// one way and amber the other.
// It is drawn only where the terminal is black, so text, selections, the cursor and
// panels keep their own colors and contrast.
//
// Uniforms used: iChannel0 (the terminal), iResolution, iTime. Nothing else. One
// texture fetch, no loops, no derivatives, no dynamic indexing, so it translates to
// Metal as is.
//
// Time: every motion has a period of 600 s; `fract(iTime / 600.0)` keeps the
// phase exact however long the terminal has been open.
// Add to config:   custom-shader = /path/to/hyper-cobalt.glsl
// Make it still:   custom-shader-animation = false

const float TAU = 6.28318530718;

float hash(vec2 v) { return fract(sin(dot(v, vec2(127.1, 311.7))) * 43758.5453); }

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);
    float t = fract(iTime / 600.0);
    vec2 p = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    float px = 1.0 / iResolution.y;

    vec3 blue = vec3(0.239, 0.490, 1.000);     // #3D7DFF
    vec3 amber = vec3(1.000, 0.706, 0.329);    // #FFB454

    // streets: 7 rows and as many columns as fit, one device-independent hairline each
    vec2 g = p * 7.0;
    vec2 id = floor(g + 0.5);
    vec2 d = abs(g - id) / 7.0;
    vec2 street = 1.0 - smoothstep(vec2(0.6 * px), vec2(1.8 * px), d);

    // one light per street and span of 3 screens; 20 to 40 whole trips per period
    float hx = hash(vec2(id.y, 3.0)), hy = hash(vec2(id.x, 8.0));
    float dirx = hx > 0.5 ? 1.0 : -1.0, diry = hy > 0.5 ? 1.0 : -1.0;
    float ax = fract(p.x * dirx / 3.0 + hx * 7.0 - t * (20.0 + floor(hx * 20.0)));
    float ay = fract(p.y * diry / 3.0 + hy * 7.0 - t * (20.0 + floor(hy * 20.0)));
    float runx = exp(-(1.0 - ax) * 16.0) * smoothstep(1.0, 0.996, ax);
    float runy = exp(-(1.0 - ay) * 16.0) * smoothstep(1.0, 0.996, ay);

    vec3 glow = blue * 0.030 * max(street.x, street.y)
              + mix(blue, amber, step(0.0, dirx)) * 0.085 * runx * exp(-d.y / (2.0 * px))
              + mix(blue, amber, step(0.0, diry)) * 0.085 * runy * exp(-d.x / (2.0 * px));

    // keep only where the terminal is black; text edges fade the glow out
    float m = max(term.r, max(term.g, term.b));
    float free_ = 1.0 - smoothstep(0.02, 0.12, m);
    // one code value of dither so the dim gradients do not band
    float n = fract(sin(dot(fragCoord, vec2(12.9898, 78.233))) * 43758.5453) - 0.5;
    glow += (n / 255.0) * smoothstep(0.0, 0.01, max(glow.r, max(glow.g, glow.b)));
    glow = max(glow, vec3(0.0));

    fragColor = vec4(term.rgb + glow * free_ * term.a, term.a);   // premultiplied: glow follows the background opacity
}
