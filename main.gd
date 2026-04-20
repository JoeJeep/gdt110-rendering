extends Node3D

# Get references to each shape
@onready var cube     = $Cube
@onready var sphere   = $Sphere
@onready var cylinder = $Cylinder
@onready var pyramid  = $Pyramid
@onready var torus    = $Torus

# Translation variables for sphere bounce
var sphere_time : float = 0.0

# Scale pulse variables for torus
var torus_time : float = 0.0

func _process(delta):
	# ROTATION - cube spins continuously on Y axis
	cube.rotate_y(delta * 1.5)

	# ROTATION - cylinder spins on X axis
	cylinder.rotate_x(delta * 1.0)

	# TRANSLATION - sphere moves back and forth using sine wave
	sphere_time += delta
	sphere.position.y = sin(sphere_time * 2.0) * 2.0

	# TRANSLATION - pyramid orbits around center
	torus_time += delta
	pyramid.position.x = sin(torus_time) * 3.0
	pyramid.position.z = cos(torus_time) * 3.0

	# SCALING - torus pulses in and out
	var pulse = 1.0 + sin(torus_time * 3.0) * 0.3
	torus.scale = Vector3(pulse, pulse, pulse)
