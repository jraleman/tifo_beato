extends RefCounted

## The real capo, bucket and scarf-raising crowd, on a terrace gig poster.
const Helpers = preload("res://tools/cover_art_helpers.gd")
const Capo = preload("res://games/tifo_beato/world/capo_rig.gd")
const Crowd = preload("res://games/tifo_beato/world/crowd_multimesh.gd")
const Options = preload("res://games/tifo_beato/tifo_beato_options.gd")


## Broad terrace stripes and a bottom title leave the megaphone room to speak.
static func design() -> Dictionary:
	return {
		"paper": Color("222e51"), "ink": Color("fff0d0"), "accent": Color("e96b51"),
		"motif": "terrace", "camera": Vector3(12, 10, 4),
		"photo": Rect2(5, 240, 1014, 570),
		"lettering": [
			{"text": "TIFO", "at": Vector2(49, 214), "size": 240},
			{"text": "BEATO", "at": Vector2(53, 936), "size": 194, "color": Color("f3c64f")},
			{"text": "MAKE THE STAND SING.", "at": Vector2(59, 989), "size": 37, "font": "mono"},
		],
	}


## Fixed shader clocks and no audio make this a static piece of original game art.
static func build(parent: Node) -> Node:
	var root := Helpers.group(parent)
	var capo := Capo.new()
	Helpers.place(root, capo, Vector3(0.8, 0, 0.5))
	capo.pose(90, false, 0.5, true)
	for index in 5:
		var material := ShaderMaterial.new()
		material.shader = Crowd.SHADER
		material.set_shader_parameter("primary", Options.BUCKET)
		material.set_shader_parameter("secondary", Options.NAVY)
		material.set_shader_parameter("raised", 1.0)
		material.set_shader_parameter("reduced_motion", true)
		var fan := Helpers.mesh(root, Crowd.fan_mesh(), material,
			Vector3(-1.8 + index * 0.7, 0.45 + index * 0.05, -0.65))
		fan.scale = Vector3.ONE * 0.72
	return root
