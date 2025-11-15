extends CharacterBody2D

@export var speed := 200.0
@onready var trail_tilemap = get_node("../TrailTileMap")

const TRAIL_ATLAS_ID := 0
const TRAIL_TILE_ID := Vector2i(0,0)	

var last_tile_pos = Vector2i()
var initialized = false

func _physics_process(delta):
	var input = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)
	
	var old_tile = trail_tilemap.local_to_map(global_position)
	
	velocity = input.normalized() * speed
	move_and_slide()
	
	var new_tile = trail_tilemap.local_to_map(global_position)
	
	# Evitar logica en el primer frame
	if not initialized:
		last_tile_pos = old_tile
		initialized = true
		return
	
	if new_tile != last_tile_pos:
		trail_tilemap.set_cell(last_tile_pos, TRAIL_ATLAS_ID, TRAIL_TILE_ID)
		last_tile_pos = new_tile
		print(new_tile)
