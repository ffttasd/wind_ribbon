@tool
extends Node3D

@export_group("Wind")
@export var emitting: bool = true:
	set(value):
		emitting = value
		_apply_settings()
@export var wind_direction: Vector3 = Vector3(-1.0, 0.05, -0.015):
	set(value):
		if value.length() < 0.001:
			value = Vector3.LEFT
		wind_direction = value
		_apply_settings()
@export var spawn_extents: Vector3 = Vector3(1.2, 1.45, 2.4):
	set(value):
		spawn_extents = Vector3(
			max(value.x, 0.01),
			max(value.y, 0.01),
			max(value.z, 0.01)
		)
		_apply_settings()
@export_range(0.0, 30.0, 0.1) var spread: float = 2.2:
	set(value):
		spread = max(value, 0.0)
		_apply_settings()
@export_range(0.0, 2.0, 0.01) var lift: float = 0.03:
	set(value):
		lift = value
		_apply_settings()
@export_range(0.0, 2.0, 0.01) var turbulence: float = 0.08:
	set(value):
		turbulence = max(value, 0.0)
		_apply_settings()

@export_group("Orientation")
@export var world_space_wind: bool = true:
	set(value):
		world_space_wind = value
		_apply_settings()
@export var use_tube_trails: bool = true:
	set(value):
		use_tube_trails = value
		_apply_settings()
@export var camera_facing: bool = false:
	set(value):
		camera_facing = value
		_apply_settings()
@export var cross_section: bool = true:
	set(value):
		cross_section = value
		_apply_settings()

@export_group("Preview")
@export var show_spawn_preview: bool = true:
	set(value):
		show_spawn_preview = value
		_apply_settings()
@export var preview_in_game: bool = false:
	set(value):
		preview_in_game = value
		_apply_settings()
@export var preview_color: Color = Color(0.8, 0.95, 1.0, 0.08):
	set(value):
		preview_color = value
		_apply_settings()

@export_group("Smoothing")
@export_range(30, 240, 1) var simulation_fps: int = 180:
	set(value):
		simulation_fps = clampi(value, 30, 240)
		_apply_settings()
@export_range(3, 12, 1) var tube_radial_steps: int = 8:
	set(value):
		tube_radial_steps = clampi(value, 3, 12)
		_apply_settings()
@export_range(2, 8, 1) var tube_section_rings: int = 6:
	set(value):
		tube_section_rings = clampi(value, 2, 8)
		_apply_settings()
@export_range(6, 64, 1) var trail_sections: int = 42:
	set(value):
		trail_sections = clampi(value, 6, 64)
		_apply_settings()
@export_range(2, 8, 1) var trail_section_segments: int = 8:
	set(value):
		trail_section_segments = clampi(value, 2, 8)
		_apply_settings()

@export_group("Fade")
@export_range(0.2, 0.85, 0.01) var mid_fade_center: float = 0.52:
	set(value):
		mid_fade_center = clamp(value, 0.2, 0.85)
		_apply_settings()
@export_range(0.04, 0.3, 0.01) var mid_fade_width: float = 0.14:
	set(value):
		mid_fade_width = clamp(value, 0.04, 0.3)
		_apply_settings()
@export_range(0.0, 1.0, 0.01) var mid_fade_strength: float = 0.0:
	set(value):
		mid_fade_strength = clamp(value, 0.0, 1.0)
		_apply_settings()
@export_range(0.0, 1.0, 0.01) var return_opacity_ratio: float = 1.0:
	set(value):
		return_opacity_ratio = clamp(value, 0.0, 1.0)
		_apply_settings()

@export_group("Strands")
@export_range(8, 256, 1) var strand_amount: int = 36:
	set(value):
		strand_amount = max(value, 1)
		_apply_settings()
@export_range(0.2, 6.0, 0.01) var strand_lifetime: float = 2.2:
	set(value):
		strand_lifetime = max(value, 0.05)
		_apply_settings()
@export_range(0.05, 3.0, 0.01) var strand_trail_lifetime: float = 1.08:
	set(value):
		strand_trail_lifetime = max(value, 0.01)
		_apply_settings()
@export_range(0.001, 0.2, 0.001) var strand_width: float = 0.05:
	set(value):
		strand_width = max(value, 0.001)
		_apply_settings()
@export_range(0.1, 30.0, 0.1) var strand_speed_min: float = 4.6:
	set(value):
		strand_speed_min = max(value, 0.1)
		_apply_settings()
@export_range(0.1, 30.0, 0.1) var strand_speed_max: float = 5.6:
	set(value):
		strand_speed_max = max(value, 0.1)
		_apply_settings()
@export_range(0.01, 1.0, 0.01) var strand_opacity: float = 0.52:
	set(value):
		strand_opacity = clamp(value, 0.01, 1.0)
		_apply_settings()
@export var strand_color: Color = Color(1, 1, 1, 1):
	set(value):
		strand_color = value
		_apply_settings()

@export_group("Veil")
@export_range(4, 128, 1) var veil_amount: int = 8:
	set(value):
		veil_amount = max(value, 1)
		_apply_settings()
@export_range(0.2, 6.0, 0.01) var veil_lifetime: float = 2.1:
	set(value):
		veil_lifetime = max(value, 0.05)
		_apply_settings()
@export_range(0.05, 3.0, 0.01) var veil_trail_lifetime: float = 1.2:
	set(value):
		veil_trail_lifetime = max(value, 0.01)
		_apply_settings()
@export_range(0.001, 0.25, 0.001) var veil_width: float = 0.06:
	set(value):
		veil_width = max(value, 0.001)
		_apply_settings()
@export_range(0.1, 30.0, 0.1) var veil_speed_min: float = 2.0:
	set(value):
		veil_speed_min = max(value, 0.1)
		_apply_settings()
@export_range(0.1, 30.0, 0.1) var veil_speed_max: float = 2.8:
	set(value):
		veil_speed_max = max(value, 0.1)
		_apply_settings()
@export_range(0.01, 1.0, 0.01) var veil_opacity: float = 0.08:
	set(value):
		veil_opacity = clamp(value, 0.01, 1.0)
		_apply_settings()
@export var veil_color: Color = Color(1, 1, 1, 1):
	set(value):
		veil_color = value
		_apply_settings()

var _strand_particles: GPUParticles3D
var _veil_particles: GPUParticles3D
var _spawn_preview: MeshInstance3D

func _ready() -> void:
	_cache_nodes()
	_apply_settings()

func _cache_nodes() -> void:
	_strand_particles = get_node_or_null("StrandParticles") as GPUParticles3D
	_veil_particles = get_node_or_null("VeilParticles") as GPUParticles3D
	_spawn_preview = get_node_or_null("SpawnPreview") as MeshInstance3D

func _apply_settings() -> void:
	if not is_inside_tree():
		return

	_cache_nodes()
	if _strand_particles == null or _veil_particles == null:
		return

	var strand_speed_range := _sorted_speeds(strand_speed_min, strand_speed_max)
	var veil_speed_range := _sorted_speeds(veil_speed_min, veil_speed_max)

	_configure_particles(
		_strand_particles,
		strand_amount,
		strand_lifetime,
		strand_trail_lifetime,
		strand_speed_range.x,
		strand_speed_range.y,
		strand_width,
		strand_opacity,
		strand_color,
		spread,
		lift,
		turbulence,
		1.15,
		0.12,
		0.45
	)

	_configure_particles(
		_veil_particles,
		veil_amount,
		veil_lifetime,
		veil_trail_lifetime,
		veil_speed_range.x,
		veil_speed_range.y,
		veil_width,
		veil_opacity,
		veil_color,
		spread * 1.6,
		lift * 0.65,
		turbulence * 0.7,
		0.55,
		0.08,
		0.28
	)

	_configure_spawn_preview()

func _configure_particles(
	particles: GPUParticles3D,
	amount_value: int,
	lifetime_value: float,
	trail_lifetime_value: float,
	speed_min_value: float,
	speed_max_value: float,
	width: float,
	opacity: float,
	color: Color,
	spread_value: float,
	lift_value: float,
	turbulence_value: float,
	glow_strength: float,
	damping_min_value: float,
	damping_max_value: float
) -> void:
	particles.amount = amount_value
	particles.lifetime = lifetime_value
	particles.preprocess = lifetime_value
	particles.randomness = 0.08
	particles.fixed_fps = simulation_fps
	particles.interpolate = true
	particles.fract_delta = true
	particles.local_coords = not world_space_wind
	particles.transform_align = GPUParticles3D.TRANSFORM_ALIGN_Y_TO_VELOCITY if use_tube_trails else GPUParticles3D.TRANSFORM_ALIGN_DISABLED
	particles.emitting = emitting
	particles.draw_passes = 1
	particles.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	particles.trail_enabled = true
	particles.trail_lifetime = trail_lifetime_value
	particles.visibility_aabb = _build_visibility_aabb(speed_max_value * lifetime_value)
	particles.process_material = _build_process_material(
		speed_min_value,
		speed_max_value,
		spread_value,
		lift_value,
		turbulence_value,
		damping_min_value,
		damping_max_value,
		_build_gradient_texture(color, opacity)
	)
	particles.draw_pass_1 = _build_trail_mesh(
		width,
		trail_lifetime_value,
		speed_max_value,
		color,
		opacity,
		glow_strength,
		camera_facing,
		cross_section
	)

func _build_process_material(
	speed_min_value: float,
	speed_max_value: float,
	spread_value: float,
	lift_value: float,
	turbulence_value: float,
	damping_min_value: float,
	damping_max_value: float,
	ramp: GradientTexture1D
) -> ParticleProcessMaterial:
	var material := ParticleProcessMaterial.new()
	material.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	material.emission_box_extents = spawn_extents
	material.direction = wind_direction.normalized()
	material.spread = spread_value
	material.gravity = Vector3(0.0, lift_value, 0.0)
	material.initial_velocity_min = speed_min_value
	material.initial_velocity_max = speed_max_value
	material.damping_min = damping_min_value
	material.damping_max = damping_max_value
	material.scale_min = 1.0
	material.scale_max = 1.0
	material.color_ramp = ramp
	material.hue_variation_min = -0.004
	material.hue_variation_max = 0.004
	material.turbulence_enabled = turbulence_value > 0.001
	material.turbulence_noise_scale = 0.9
	material.turbulence_influence_min = turbulence_value * 0.004
	material.turbulence_influence_max = turbulence_value * 0.025
	material.turbulence_initial_displacement_min = 0.0
	material.turbulence_initial_displacement_max = turbulence_value * 0.008
	return material

func _build_trail_mesh(
	width: float,
	trail_lifetime_value: float,
	max_speed: float,
	color: Color,
	opacity: float,
	glow_strength: float,
	camera_facing_value: bool,
	cross_section_value: bool
) -> Mesh:
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.blend_mode = BaseMaterial3D.BLEND_MODE_MIX
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.billboard_mode = BaseMaterial3D.BILLBOARD_DISABLED if use_tube_trails else (BaseMaterial3D.BILLBOARD_PARTICLES if camera_facing_value else BaseMaterial3D.BILLBOARD_DISABLED)
	material.vertex_color_use_as_albedo = true
	material.use_particle_trails = true
	material.albedo_color = Color(color.r, color.g, color.b, opacity)
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = glow_strength

	var curve := Curve.new()
	curve.add_point(Vector2(0.0, 0.0))
	curve.add_point(Vector2(0.08, 0.52))
	curve.add_point(Vector2(0.45, 1.0))
	curve.add_point(Vector2(1.0, 0.0))

	var sections: int = max(trail_sections, 6)
	if use_tube_trails:
		var mesh := TubeTrailMesh.new()
		mesh.radius = width * 0.5
		mesh.radial_steps = tube_radial_steps
		mesh.sections = sections
		mesh.section_length = trail_lifetime_value * max_speed / max(float(sections), 1.0)
		mesh.section_rings = tube_section_rings
		mesh.curve = curve
		mesh.material = material
		return mesh

	var ribbon := RibbonTrailMesh.new()
	ribbon.size = width
	ribbon.sections = sections
	ribbon.section_segments = trail_section_segments
	ribbon.section_length = trail_lifetime_value * max_speed / max(float(sections), 1.0)
	ribbon.shape = RibbonTrailMesh.SHAPE_CROSS if cross_section_value else RibbonTrailMesh.SHAPE_FLAT
	ribbon.curve = curve
	ribbon.material = material
	return ribbon

func _build_gradient_texture(base_color: Color, opacity: float) -> GradientTexture1D:
	var fade_entry: float = clamp(mid_fade_center - mid_fade_width, 0.08, 0.9)
	var fade_exit: float = clamp(mid_fade_center + mid_fade_width, fade_entry + 0.04, 0.95)
	var fade_alpha: float = opacity * (1.0 - mid_fade_strength)
	var return_alpha: float = opacity * return_opacity_ratio

	var gradient := Gradient.new()
	gradient.offsets = PackedFloat32Array([0.0, 0.1, fade_entry, mid_fade_center, fade_exit, 1.0])
	gradient.colors = PackedColorArray([
		Color(base_color.r, base_color.g, base_color.b, 0.0),
		Color(base_color.r, base_color.g, base_color.b, opacity * 0.7),
		Color(base_color.r, base_color.g, base_color.b, opacity),
		Color(base_color.r, base_color.g, base_color.b, fade_alpha),
		Color(base_color.r, base_color.g, base_color.b, return_alpha),
		Color(base_color.r, base_color.g, base_color.b, 0.0)
	])

	var texture := GradientTexture1D.new()
	texture.gradient = gradient
	texture.width = 128
	return texture

func _build_visibility_aabb(distance: float) -> AABB:
	var horizontal_padding: float = max(distance, 2.0) + spawn_extents.x + 1.0
	var padding := Vector3(
		horizontal_padding,
		spawn_extents.y + 1.6,
		spawn_extents.z + 1.6
	)
	return AABB(-padding, padding * 2.0)

func _sorted_speeds(speed_a: float, speed_b: float) -> Vector2:
	return Vector2(min(speed_a, speed_b), max(speed_a, speed_b))

func _configure_spawn_preview() -> void:
	if _spawn_preview == null:
		return

	_spawn_preview.visible = show_spawn_preview and (Engine.is_editor_hint() or preview_in_game)
	_spawn_preview.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

	var box_mesh := _spawn_preview.mesh as BoxMesh
	if box_mesh == null:
		box_mesh = BoxMesh.new()
		_spawn_preview.mesh = box_mesh
	box_mesh.size = spawn_extents * 2.0

	var material := _spawn_preview.material_override as StandardMaterial3D
	if material == null:
		material = StandardMaterial3D.new()
		_spawn_preview.material_override = material

	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.albedo_color = preview_color
	material.emission_enabled = true
	material.emission = Color(preview_color.r, preview_color.g, preview_color.b, 1.0)
	material.emission_energy_multiplier = 0.35
