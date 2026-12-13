extends Label
var money = 0
var skill = 1
var speed = 1
var payout = 1
signal money_amount

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta:):
	money_amount.emit(money)
	text = str(int(money))
	money = money + .1*skill*speed*payout
	


func _cost(cost) -> void:
	money = money-cost


func _on_knob_speed(speed2) -> void:
	speed = speed2


func _on_slider_2_skill(skill2) -> void:
	skill = skill2


func _on_slider_payout(payout2) -> void:
	payout = payout2
