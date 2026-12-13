extends Sprite2D
var active = 0
var active2 = 0
var money = 0
var money_here = 0
var unlocked = 0
signal unlock
signal cost
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if active == 1:
		if active2 == 1:
			if unlocked == 0:
				$Button3.visible = false
				$"../Button2Open".visible = true
			else:
				$"../Button2Open".visible = false
				$"../Button2OpenPressed".visible = true


func _on_money_money_amount(money) -> void:
	money_here = money


func _on_button_3_pressed() -> void:
	
	if active == 0:
		
		if money_here >= 1000000000000:
			cost.emit(1000000000000)
			rotation_degrees = 90
			active = 1



func _on_button_4_pressed() -> void:
	if active2 == 0:
		if money_here >= 1000000000000:
			cost.emit(1000000000000)
			$"../Keyhole2".rotation_degrees = 90
			active2 = 1



func _on_button_pressed() -> void:
	if active == 1:
		if active2 == 1:
			if unlocked ==0:
				if money_here >= 1000000000000:
					cost.emit(1000000000000)
					unlocked = 1
					unlock.emit()
			
