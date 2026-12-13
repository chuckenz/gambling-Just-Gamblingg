extends AnimatedSprite2D
@onready var knob: AnimatedSprite2D = $"."
@onready var splosion: AnimatedSprite2D = $splosion

var knob_level = 1
signal cost
var money_here = 0
var arrow = -75
signal click
signal splosion_sfx
var unlocked = 0
signal speed
## freaky mouse stuff

##
# Called when the node enters the scene tree for the first time.
func _ready():
	pass 
	'animated_sprite_2d.play("default")'


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $Arrow.rotation_degrees < arrow:
		$Arrow.rotation_degrees += 1
		knob.play("default")
	else:
		knob.stop()
	if $Arrow.rotation_degrees > 225:
		$Arrow.rotation_degrees -= 1
		arrow = 224
		splosion.play("default")
		splosion_sfx.emit()
		$Button.visible = false
		$BrokenButton.visible = true
	if (10**knob_level)*10 < 1000000000:
		$Button/Label.text = str((10**knob_level)*10)
	else:
		if knob_level == 8:
			$Button/Label.text = ("1b")
		else:
			if knob_level == 9:
				$Button/Label.text = ("10b")
			else:
				if unlocked == 1:
					$Button/Label.text = ("1t")
				else:
					$Button/Label.text = ("max")
	if knob_level == 11:
		if money_here >= 10000000000000:
			$"../Label".visible = true
			

func _on_money_money_amount(money) -> void:
	money_here=money


func _on_button_pressed() -> void:
	click.emit()
	if knob_level == 10:
		if unlocked == 1:
			if money_here >= 1000000000000:
				cost.emit(1000000000000)
				knob_level += 1
				speed.emit(1000)
				arrow = 226
	else:
		if knob_level <= 9:
			if money_here >= (10**knob_level)*10:
				cost.emit((10**knob_level)*10)
				knob_level += 1
				speed.emit(knob_level**3)
				arrow +=20
				if knob_level == 6:
					arrow = 80
				


func _on_keyhole_unlock() -> void:
	unlocked = 1
	
