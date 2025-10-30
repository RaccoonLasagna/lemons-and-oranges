extends CharacterBody2D

const tile_size: Vector2 = (Vector2(16, 16))
var sprite_tween: Tween
@export var tilemaplayer: TileMapLayer

func _physics_process(delta: float) -> void:
	var player_position = tilemaplayer.local_to_map(global_position-Vector2(0, 8)) # Needs to look above the player for some reason??
	var tile_data = tilemaplayer.get_cell_tile_data(player_position).terrain
	print(player_position)
	print(tile_data)
	
	if Input.is_action_just_pressed("up") and !$up.is_colliding():
		move(Vector2(0, -1))
	if Input.is_action_just_pressed("down") and !$down.is_colliding():
		move(Vector2(0, 1))
	if Input.is_action_just_pressed("left") and !$left.is_colliding():
		move(Vector2(-1, 0))
	if Input.is_action_just_pressed("right") and !$right.is_colliding():
		move(Vector2(1, 0))

func move(dir: Vector2):
	global_position += tile_size * dir
	$Sprite2D.global_position -= tile_size * dir
	
	if sprite_tween:
		sprite_tween.kill()
	sprite_tween = create_tween()
	sprite_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_tween.tween_property($Sprite2D, "global_position", global_position, 0.185).set_trans(Tween.TRANS_SINE)
