struct VertexOut {
    @builtin(position) pos : vec4<f32>,
    @location(0) uv : vec2<f32>,
};

@vertex
fn vs_main(@builtin(vertex_index) index : u32) -> VertexOut {
    var positions = array<vec2<f32>, 3>(
        vec2<f32>(-1.0, -3.0),
        vec2<f32>(3.0, 1.0),
        vec2<f32>(-1.0, 1.0)
    );
    var out : VertexOut;
    let p = positions[index];
    out.pos = vec4<f32>(p, 0.0, 1.0);
    out.uv = (p + vec2<f32>(1.0, 1.0)) * 0.5;
    return out;
}

@fragment
fn fs_main(in: VertexOut) -> @location(0) vec4<f32> {
    let glow = 0.35 + (sin((in.uv.x + in.uv.y) * 8.0) * 0.15);
    let color = vec3<f32>(0.05 + glow, 0.16 + (in.uv.y * 0.35), 0.42 + (in.uv.x * 0.25));
    return vec4<f32>(color, 1.0);
}
