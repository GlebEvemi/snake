extends Node2D

@export var tile_size: int = 20
@export var step_time: float = 0.2

var direction := Vector2.RIGHT
var new_dir := Vector2.RIGHT
var step_timer := 0.0

# позиция в СЕТКЕ, а не в пикселях
var grid_pos: Vector2i

const DIR_BY_ACTION := {
	"turn_left":  Vector2.LEFT,
	"turn_right": Vector2.RIGHT,
	"up":         Vector2.UP,
	"down":       Vector2.DOWN
}

func _ready():
	grid_pos = Vector2i(position / tile_size)
	position = grid_pos * tile_size

func _physics_process(delta: float) -> void:
	step_timer += delta
	
	if step_timer >= step_time:
		step_timer = 0.0
		
		# применяем новое направление
		if new_dir != -direction:
			direction = new_dir
		
		# двигаемся на 1 клетку
		grid_pos += Vector2i(direction)
		position = grid_pos * tile_size

func _input(event: InputEvent) -> void:
	for action in DIR_BY_ACTION:
		if event.is_action_pressed(action):
			new_dir = DIR_BY_ACTION[action]
