extends Node3D

var xr_interface : XRInterface

func _ready():
	xr_interface = XRServer.find_interface("OpenXR")
	if xr_interface and xr_interface.is_initialized():
		get_viewport().use_xr = true

func _on_portal_pindah_body_entered(body: Node3D) -> void:
	# CCTV tetap menyala untuk jaga-jaga
	print("Menyentuh: ", body.name)
	
	# Kita ubah deteksinya menggunakan tipe benda (CharacterBody3D)
	if body is CharacterBody3D:
		print("Pemain terdeteksi! Meluncur ke akar...")
		get_tree().change_scene_to_file("res://level_akar.tscn")
