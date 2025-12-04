extends Sprite2D

@export var normal_texture: Texture2D
@export var collected_texture: Texture2D
@onready var audio = $AudioStreamPlayer2D

var collected: bool = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if collected or body.name !="player": 
		return
	audio.play()
	collected = true
	texture = collected_texture


func _ready() -> void:
	collected = false
	texture = normal_texture
	
