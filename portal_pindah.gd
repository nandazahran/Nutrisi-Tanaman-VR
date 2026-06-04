extends Area3D

func _on_body_entered(body: Node3D) -> void:
	# CCTV mendeteksi apapun yang masuk
	print("Portal disentuh oleh: ", body.name)
	
	# Memeriksa apakah yang menyentuh adalah pemain (bukan lantai)
	if body.name == "PlayerBody" or body is CharacterBody3D:
		print("Pemain terdeteksi! Pindah ke level akar...")
		get_tree().change_scene_to_file("res://level_akar.tscn")
