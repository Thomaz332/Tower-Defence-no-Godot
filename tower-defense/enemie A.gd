extends Node2D

@export var speed = 500

func _process(delta):
	var path_follow = get_parent()
	if path_follow and path_follow is PathFollow2D:
		path_follow.progress += speed * delta

		if path_follow.progress_ratio >= 1.0:
			queue_free()
