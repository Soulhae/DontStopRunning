extends CharacterBody3D


var move_speed: float = 0
var losing_speed: float = 0.05
var gaining_speed: float = 0.5
var is_left: bool = false
var is_right: bool = false
#var is_neutral: bool = true

@onready var label_3d: Label3D = $Label3D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY

	label_3d.text = str(velocity.z)

	if Input.is_action_just_pressed("left"):
		if is_left and velocity.z != 0:
			#Feedback de error por presionar la tecla equivocada
			velocity.z = velocity.z + 50*losing_speed
			if velocity.z >= 0:
				velocity.z = 0
		else:
			velocity.z = velocity.z - gaining_speed
		
		is_right = false
		is_left = true
		
	if Input.is_action_just_pressed("right"):
		#print("Antes ", is_right)
		if is_right and velocity.z != 0:
			#Feedback de error por presionar la tecla equivocada
			velocity.z = velocity.z + 50*losing_speed
			if velocity.z >= 0:
				velocity.z = 0
		else:
			velocity.z = velocity.z - gaining_speed
		
		is_left = false
		is_right = true
		#print("Después ", is_right)

	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#if direction:
	#	velocity.x = direction.x * SPEED
	#	velocity.z = direction.z * SPEED
	#else:
	#	velocity.x = move_toward(velocity.x, 0, SPEED)
	if velocity.z < 0:
		velocity.z = move_toward(velocity.z, 0, losing_speed)
	
	if velocity.z == 0:
		is_left = false
		is_right = false
		#is_neutral = true

	move_and_slide()
