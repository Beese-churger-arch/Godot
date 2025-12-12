extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
var direction
var health=100
@onready var collision_shape_2d: CollisionShape2D = $Killzone/CollisionShape2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var swordhit: Area2D = $AnimatedSprite2D/File/Swordhit
@onready var animation_player: AnimationPlayer = $AnimatedSprite2D/File/AnimationPlayer
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		$AnimatedSprite2D/File/AnimationPlayer.play("sword")
	if event.is_action_released("attack"):
		animated_sprite_2d.play("idle")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	# chooses direction either:-1,0 or 1
	var direction := Input.get_axis("left", "right")
	#flip the sprite
	if direction >0:
		animated_sprite_2d.flip_h=false
	elif direction <0:
		animated_sprite_2d.flip_h=true
#play animations
	if is_on_floor():
		if direction ==0:
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("jump")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	


func _on_swordhit_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.is_in_group("hurtbox"):
		area.take_damage()
