extends Sprite2D
var slider2_level = 1
var money = 0
var money_here = 0
signal cost
signal skill
@onready var animated_sprite_2d_3: AnimatedSprite2D = $AnimatedSprite2D3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (10**slider2_level)*10 < 1000000000:
		$Button5/Label.text = str((10**slider2_level)*10)
	else:
		if slider2_level == 8:
			$Button5/Label.text = ("1b")
		else:
			if slider2_level == 9:
				$Button5/Label.text = ("10b")
			else:
				if slider2_level == 10:
					$Button5/Label.text = ("100b")
				else:
					$Button5/Label.text = ("max")


func _on_button_pressed() -> void:
	
	if slider2_level == 10:
		if money_here >= 100000000000:
			cost.emit(100000000000)
			slider2_level += 1
			skill.emit(5000)
			$SliderThingy.move_local_y(-12)
			animated_sprite_2d_3.play("default")
			$"../knob/AudioStreamPlayer/AudioStreamPlayer".play()
	else:
		
		if slider2_level <= 9:
			
			if money_here >= (10**slider2_level)*10:
				cost.emit((10**slider2_level)*10)
				slider2_level += 1
				skill.emit(slider2_level**3)
				$SliderThingy.move_local_y(-10.4)

	


func _on_money_money_amount(money) -> void:
	money_here = money
