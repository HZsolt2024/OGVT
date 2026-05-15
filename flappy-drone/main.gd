extends Node2D
var SPEED = 5
var felsohatar  = 14
var alsohatar = 344
var score = 0
var jovalasz = true

@onready var battery: AnimatedSprite2D = $battery
@onready var timer: Timer = $Timer
@onready var dron: Area2D = $Dron
@onready var lufiPlayer: AnimationPlayer = $AnimationPlayer
@onready var valasz_3: Label = $Node2D/valasz3
@onready var valasz_2: Label = $Node2D/valasz2
@onready var valasz_1: Label = $Node2D/valasz1
@onready var kerdes: Label = $Node2D/Kerdes
@onready var scoreText: Label = $Node2D/Score
@onready var game_over: Label = $Node2D/gameOver
@onready var final_score: Label = $Node2D/FinalScore
@onready var restart: Button = $restart


var droneHP = 4

func _on_timer_timeout() -> void:
	jovalasz = true
	timer.stop()
	GameData.droneControll = false
	lufiPlayer.play("lufizas")
	await lufiPlayer.animation_finished
	GameData.index = randi()%GameData.correct.size()
	GameData.droneControll = true
	if jovalasz:
		score += 1
	print(score)
	timer.start()







func _process(delta: float) -> void:
	if GameData.droneControll:
		if Input.is_action_pressed("down") && dron.global_position.y < alsohatar:
			dron.global_position.y += 1 * SPEED
		if Input.is_action_pressed("up") && dron.global_position.y > felsohatar:
			dron.global_position.y -= 1 * SPEED
			
	kerdes.text = GameData.kerdes[GameData.index]
	valasz_1.text = GameData.valasz1[GameData.index]
	valasz_2.text = GameData.valasz2[GameData.index]
	valasz_3.text = GameData.valasz3[GameData.index]
	scoreText.text = str(score)
	
	
	
	
	if droneHP == 0:
		restart.visible = true
		timer.stop()
		game_over.visible = true
		kerdes.visible = false
		valasz_1.visible = false
		valasz_2.visible = false
		valasz_3.visible = false
		battery.visible = false
		dron.visible = false
		final_score.text = "Elért pontszám: " + str(score)
	



func _on_dron_area_entered(area: Area2D) -> void:
	droneHP -= 1
	battery.frame = droneHP - 1
	jovalasz = false


func _on_restart_button_up() -> void:
	score = 0
	droneHP = 4
	timer.start()
	game_over.visible = false
	kerdes.visible = true
	valasz_1.visible = true
	valasz_2.visible = true
	valasz_3.visible = true
	battery.visible = true
	dron.visible = true
	final_score.text = ""
	restart.visible = false
	battery.frame = 3
