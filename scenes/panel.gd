extends Panel
class_name panel

var time := 0.0
var minutes := 0
var seconds := 0
var msec := 0

func _process(delta) -> void:
	time += delta
	@warning_ignore("narrowing_conversion")
	msec = fmod(time, 1) * 100
	@warning_ignore("narrowing_conversion")
	seconds = fmod(time, 60)
	@warning_ignore("narrowing_conversion")
	minutes = fmod(time, 3600) / 60
	$Label.text = "%02d:" % minutes
	$Label2.text = "%02d." % seconds
	$Label3.text = "%02d" % msec

func stop() -> void:
	set_process(false)

func get_time_formatted() -> String:
	return "%02d:%02d.%02d" % [minutes, seconds, msec]


func _on_area_2d_body_entered(body: Node2D) -> void:
	stop()
	$Label4.text = "Your time is: %s" % get_time_formatted()
	$Button.visible = true


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
	pass # Replace with function body.
