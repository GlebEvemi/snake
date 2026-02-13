extends CharacterBody2D


@export var speed := 300.0
const JUMP_VELOCITY = -400.0
var direction := Vector2.RIGHT
var new_dir: Vector2

const DIR_BY_ACTION := {
	"turn_left":  Vector2.LEFT,
	"turn_right": Vector2.RIGHT,
	"up":      Vector2.UP,
	"down":    Vector2.DOWN
}


func _physics_process(delta: float) -> void:
	
	velocity = direction * speed

	move_and_slide()



func _input(event: InputEvent) -> void:
	for action in DIR_BY_ACTION:
		if event.is_action_pressed(action):
			new_dir = DIR_BY_ACTION[action]
			
			if new_dir != -direction:
				direction = new_dir
