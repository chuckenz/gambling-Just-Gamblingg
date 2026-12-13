extends Sprite2D
var slider_level = 1
var money = 0
var money_here = 0
signal cost
signal payout
@onready var animated_sprite_2d_2: AnimatedSprite2D = $AnimatedSprite2D2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (10**slider_level)*10 < 1000000000:
		$Button4/Label.text = str((10**slider_level)*10)
	else:
		if slider_level == 8:
			$Button4/Label.text = ("1b")
		else:
			if slider_level == 9:
				$Button4/Label.text = ("10b")
			else:
				if slider_level == 10:
					$Button4/Label.text = ("100b")
				else:
					$Button4/Label.text = ("max")


func _on_button_pressed() -> void:
	pass
	

	


func _on_money_money_amount(money) -> void:
	money_here = money


func _on_button2_pressed() -> void:
	if slider_level == 10:
		if money_here >= 100000000000:
			cost.emit(100000000000)
			slider_level += 1
			payout.emit(5000)
			$SliderThingy2.move_local_y(-12)
			animated_sprite_2d_2.play()
			$"../knob/AudioStreamPlayer/AudioStreamPlayer".play()
	else:
		
		if slider_level <= 9:
			
			if money_here >= (10**slider_level)*10:
				cost.emit((10**slider_level)*10)
				slider_level += 1
				payout.emit(slider_level**3)
				$SliderThingy2.move_local_y(-10.4)
