extends CharacterBody2D

@export var speed := 200.0
@export var jump_force := -400.0
@export var gravity := 900.0
@export var look_ahead_distance := 80.0
@export var look_ahead_speed := 5.0
@export var jump_cut_multiplier := 0.5
@export var fall_gravity_multiplier := 1.5
@export var coyote_time := 0.15
@export var jump_buffer_time := 0.15

# DASH
@export var dash_speed := 450.0
@export var dash_min_time := 0.08
@export var dash_max_time := 0.25

# DASH JUMP
@export var dash_jump_window := 0.15

# WALL
@export var wall_slide_speed := 100.0
@export var wall_jump_force_x := 250.0
@export var wall_jump_force_y := -400.0
@export var wall_jump_lock_time := 0.15

var coyote_timer := 0.0
var jump_buffer_timer := 0.0
var dash_jump_timer := 0.0
var wall_jump_lock_timer := 0.0

var current_look_ahead := 0.0

var is_dashing := false
var dash_timer := 0.0
var dash_direction := 0

var facing_direction := 1
var can_air_dash := true

var is_wall_sliding := false

func _physics_process(delta):
	# ---------------------------
	# INPUT BUFFER
	# ---------------------------
	if Input.is_action_just_pressed("ui_accept"):
		jump_buffer_timer = jump_buffer_time
	else:
		jump_buffer_timer = max(jump_buffer_timer - delta, 0)

	# ---------------------------
	# TIMERS
	# ---------------------------
	dash_jump_timer = max(dash_jump_timer - delta, 0)
	wall_jump_lock_timer = max(wall_jump_lock_timer - delta, 0)

	# ---------------------------
	# COYOTE + RESET DASH
	# ---------------------------
	if is_on_floor():
		coyote_timer = coyote_time
		can_air_dash = true
	else:
		coyote_timer = max(coyote_timer - delta, 0)

	var direction = Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		facing_direction = sign(direction)

	# ---------------------------
	# WALL SLIDE (COM RESET CONTROLADO)
	# ---------------------------
	is_wall_sliding = false
	if is_on_wall() and not is_on_floor() and velocity.y > 0 and wall_jump_lock_timer <= 0:
		if not is_wall_sliding:
			can_air_dash = true
		is_wall_sliding = true

	# ---------------------------
	# INICIAR DASH
	# ---------------------------
	if Input.is_action_just_pressed("dash"):
		var can_dash := false
		
		if is_on_floor():
			can_dash = true
		elif can_air_dash:
			can_dash = true
			can_air_dash = false
		
		if can_dash:
			is_dashing = true
			dash_timer = 0.0
			
			if direction != 0:
				dash_direction = sign(direction)
			else:
				dash_direction = facing_direction

	# ---------------------------
	# DASH
	# ---------------------------
	if is_dashing:
		dash_timer += delta

		velocity.x = dash_direction * dash_speed
		velocity.y = 0

		var released = Input.is_action_just_released("dash")
		var reached_max = dash_timer >= dash_max_time
		var can_cancel = dash_timer >= dash_min_time

		if reached_max or (released and can_cancel):
			is_dashing = false
			
			if not is_on_floor():
				dash_jump_timer = dash_jump_window

	# ---------------------------
	# GRAVIDADE
	# ---------------------------
	if not is_on_floor():
		if is_wall_sliding:
			velocity.y = min(velocity.y + gravity * delta, wall_slide_speed)
		else:
			if velocity.y > 0:
				velocity.y += gravity * fall_gravity_multiplier * delta
			else:
				velocity.y += gravity * delta

	# ---------------------------
	# MOVIMENTO HORIZONTAL
	# ---------------------------
	if not is_dashing:
		velocity.x = direction * speed

	# ---------------------------
	# WALL JUMP
	# ---------------------------
	if jump_buffer_timer > 0 and is_wall_sliding:
		var wall_dir = -sign(get_wall_normal().x)

		velocity.x = wall_dir * wall_jump_force_x
		velocity.y = wall_jump_force_y

		jump_buffer_timer = 0.0
		dash_jump_timer = 0.0
		coyote_timer = 0.0

		wall_jump_lock_timer = wall_jump_lock_time

	# ---------------------------
	# PULO NORMAL
	# ---------------------------
	elif jump_buffer_timer > 0 and (coyote_timer > 0 or dash_jump_timer > 0):
		velocity.y = jump_force
		jump_buffer_timer = 0.0
		coyote_timer = 0.0
		dash_jump_timer = 0.0

	# ---------------------------
	# JUMP CUT
	# ---------------------------
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= jump_cut_multiplier

	move_and_slide()
	apply_look_ahead(delta)


func apply_look_ahead(delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	var target = 0.0
	
	if direction != 0:
		target = direction * look_ahead_distance
	else:
		target = current_look_ahead * 0.9
	
	current_look_ahead = lerp(current_look_ahead, target, look_ahead_speed * delta)
	$Camera2D.offset.x = current_look_ahead
