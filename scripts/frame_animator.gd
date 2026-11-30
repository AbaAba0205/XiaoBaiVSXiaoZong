extends Node

class_name FrameAnimator

var target: Sprite2D
var frames: Array[Texture2D] = []
var durations: Array[float] = []
var frame_index := 0
var timer := 0.0
var loop := true
var playing := true

func setup(target_sprite: Sprite2D, frame_list: Array[Texture2D], duration_list: Array[float], should_loop := true) -> void:
	target = target_sprite
	frames = frame_list
	durations = duration_list
	loop = should_loop
	frame_index = 0
	timer = 0.0
	playing = true
	if target != null and not frames.is_empty():
		target.texture = frames[0]

func _process(delta: float) -> void:
	if not playing or target == null or frames.size() <= 1:
		return
	timer += delta
	var duration := 0.1
	if frame_index < durations.size():
		duration = max(0.016, durations[frame_index])
	if timer < duration:
		return
	timer -= duration
	frame_index += 1
	if frame_index >= frames.size():
		if loop:
			frame_index = 0
		else:
			frame_index = frames.size() - 1
			playing = false
	target.texture = frames[frame_index]
