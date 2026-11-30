extends Node2D

const COLS := 9
const ROWS := 5
const GRID_X := [213, 288, 354, 422, 488, 558, 628, 698, 760, 832]
const GRID_Y := [63, 148, 232, 323, 401, 485]
const CELL_W := 69
const CELL_H := 84
const GRID_ORIGIN := Vector2(213, 63)
const CARD_X := 16
const CARD_Y := 92
const CARD_W := 124
const CARD_H := 48
const CARD_GAP := 6
const PLANT_SCALE := Vector2(0.30, 0.30)
const ENEMY_SCALE := Vector2(0.30, 0.30)
const CART_SCALE := Vector2(0.30, 0.30)
const CHEW_SCALE := Vector2(0.22, 0.22)

const HEART_START := 150
const DEVELOPER_MODE := false
const DEVELOPER_HEARTS := 99999
const HEART_DROP_VALUE := 25
const HEART_PICKUP_LIFETIME := 10.0
const VIEWPORT_SIZE := Vector2(846, 511)
const EARLY_GAME_GRACE_TIME := 18.0
const SMALL_WAVE_DURATION := 20.0
const BIG_WAVE_DURATION := 14.0
const WAVES_PER_BIG_WAVE := 3
const LASER_VICTIM_DURATION := 1.2
const START_SCREEN_TEXTURE_KEYS := [
	"start_background_1",
	"start_background_2",
	"start_background_3",
]
const START_BACKGROUND_BGM_PATHS := [
	"res://assets_audio/05_背景音乐/背景一bgm.MP3",
	"res://assets_audio/05_背景音乐/背景二bgm.MP3",
	"res://assets_audio/05_背景音乐/背景三bgm.MP3",
]
const BATTLE_BGM_PATHS := [
	"res://assets_audio/05_背景音乐/战斗bgm1.MP3",
	"res://assets_audio/05_背景音乐/战斗bgm2.MP3",
	"res://assets_audio/05_背景音乐/战斗bgm3.MP3",
	"res://assets_audio/05_背景音乐/战斗bgm4.MP3",
	"res://assets_audio/05_背景音乐/战斗bgm5.MP3",
]
const START_TITLE_POSITIONS := [
	Vector2(42, 82),
	Vector2(514, 92),
	Vector2(44, 90),
]
const START_SUBTITLE_POSITIONS := [
	Vector2(44, 122),
	Vector2(516, 130),
	Vector2(46, 128),
]
const START_BUTTON_RECTS := [
	Rect2(556, 386, 208, 58),
	Rect2(604, 390, 190, 54),
	Rect2(58, 382, 194, 54),
]
const START_SWITCH_BUTTON_RECTS := [
	Rect2(556, 452, 96, 34),
	Rect2(604, 452, 88, 32),
	Rect2(58, 444, 92, 32),
]
const START_UNITS_BUTTON_RECTS := [
	Rect2(668, 452, 96, 34),
	Rect2(706, 452, 88, 32),
	Rect2(160, 444, 92, 32),
]
const START_OVERLAY_COLORS := [
	Color(0.0, 0.0, 0.0, 0.10),
	Color(0.08, 0.02, 0.06, 0.18),
	Color(0.02, 0.03, 0.10, 0.16),
]
const START_TITLE_COLORS := [
	Color(1.0, 0.96, 0.78),
	Color(1.0, 0.78, 0.90),
	Color(0.86, 0.93, 1.0),
]
const START_SUBTITLE_COLORS := [
	Color(0.96, 0.88, 0.70),
	Color(0.96, 0.68, 0.84),
	Color(0.70, 0.82, 1.0),
]
const START_BUTTON_COLORS := [
	Color(1.0, 0.78, 0.34, 0.92),
	Color(0.94, 0.42, 0.66, 0.90),
	Color(0.52, 0.63, 0.95, 0.90),
]
const START_BUTTON_BORDER_COLORS := [
	Color(0.32, 0.22, 0.12, 0.72),
	Color(0.18, 0.05, 0.16, 0.80),
	Color(0.05, 0.08, 0.22, 0.82),
]
const START_BUTTON_TEXT_COLORS := [
	Color(0.24, 0.16, 0.08),
	Color(1.0, 0.94, 0.98),
	Color(0.96, 0.98, 1.0),
]
const START_ANIM_KEYS := {
	"start_background_2": "start_background_2",
	"start_background_3": "start_background_3",
}
const START_BACKGROUND_FRAME_CACHE_LIMIT := 12

const UNIT_INTRO_ITEMS := [
	{"id": "heart_producer", "type": "防御", "role": "经济", "desc": "放下后很快产出第一颗爱心，之后也会定时产出。记得点击收起来。", "quote": "它每天都认真攒爱心，虽然动作慢慢的，但心意很满。"},
	{"id": "shooter", "type": "防御", "role": "远程", "desc": "向前发射泡泡弹，负责稳定清理同一行的小棕。适合摆在后排持续输出。", "quote": "坦克小白不想打架，它只是觉得泡泡飞出去很有趣。"},
	{"id": "wall", "type": "防御", "role": "阻挡", "desc": "耐久高，能挡住小棕，给同行的输出争取时间。每次放置会随机换一套外观。", "quote": "只要零食还没吃完，它就不会轻易让开。"},
	{"id": "bomb", "type": "防御", "role": "爆发", "desc": "准备片刻后爆发，对周围 3×3 范围的小棕造成高伤害，然后离场。", "quote": "平时叫不醒，一醒来整片花园都会知道。"},
	{"id": "melee", "type": "防御", "role": "近战", "desc": "连续攻击同一行、离自己最近的小棕。等坚果挡住敌人，再在附近补上它。", "quote": "它不是不高兴，只是在等小棕再靠近一点。"},
	{"id": "slow", "type": "防御", "role": "减速", "desc": "释放一次冷气，减速周围 3×3 范围的小棕，然后离场。", "quote": "看起来安安静静，里面装满了冷冷的黏糊气。"},
	{"id": "flag", "type": "进攻", "role": "波次", "desc": "随大波次登场，贴近小白后和其他小棕一样会停下来贴贴。", "quote": "它总是第一个举旗，因为它觉得仪式感很重要。"},
	{"id": "fast", "type": "进攻", "role": "高速", "desc": "低耐久高速单位，会逼迫玩家提前布防。不要等它贴脸后才想起补墙。", "quote": "它不知道终点在哪，但它确信自己快到了。"},
	{"id": "tank", "type": "进攻", "role": "高血量", "desc": "走得慢，耐久高。可以持续输出，也可以等它和其他小棕扎堆时用赖床炸弹。", "quote": "它不是生气，只是今天黏糊指数比较高。"},
	{"id": "tough", "type": "进攻", "role": "基础", "desc": "前几波最常见的小棕，碰到小白就会停下来贴贴。", "quote": "它走得不急，因为它觉得自己迟早会蹭到小白。"},
	{"id": "shooter", "type": "进攻", "role": "远程", "desc": "向同行前方的小白发射黏液泡泡。贴住小白时仍靠泡泡造成伤害。", "quote": "它坚持说自己只是路过地球，泡泡炮没有发表意见。"},
	{"id": "laser", "type": "进攻", "role": "破防", "desc": "碰到第一个小白时发动激光，短暂演出后双方一起离场。", "quote": "它认真起来的时候，小白最好先躲一下。"},
	{"id": "dash", "type": "进攻", "role": "突进", "desc": "高速冲向第一个小白，撞上时造成一次强力伤害，随后自己也会离场。", "quote": "出门前从不看地图，只负责冲，剩下交给黏糊。"},
]

const TEXTURES := {
	"heart_producer": "res://assets_static/plants/heart_producer.png",
	"wall_1": "res://assets_static/plants/wall_1.png",
	"wall_2": "res://assets_static/plants/wall_2.png",
	"wall_3": "res://assets_static/plants/wall_3.png",
	"wall_4": "res://assets_static/plants/wall_4.png",
	"bomb_idle": "res://assets_static/plants/bomb_idle.png",
	"bomb_ready": "res://assets_static/plants/bomb_ready.png",
	"melee_idle": "res://assets_static/plants/melee_idle.png",
	"melee_attack": "res://assets_static/plants/melee_attack.png",
	"shooter": "res://assets_static/plants/shooter.png",
	"slow": "res://assets_static/plants/slow.png",
	"cart_idle": "res://assets_static/plants/cart_idle.png",
	"cart_run": "res://assets_static/plants/cart_run.png",
	"enemy_flag": "res://assets_static/enemies/flag.png",
	"enemy_shooter": "res://assets_static/enemies/shooter.png",
	"enemy_tank": "res://assets_static/enemies/tank.png",
	"enemy_fast": "res://assets_static/enemies/fast.png",
	"enemy_tough": "res://assets_static/enemies/tough.png",
	"enemy_laser": "res://assets_static/enemies/laser.png",
	"enemy_dash": "res://assets_static/enemies/dash.png",
	"plant_fall_1": "res://assets_static/plants/fall_1.png",
	"plant_fall_2": "res://assets_static/plants/fall_2.png",
	"enemy_fall_1": "res://assets_static/enemies/fall_1.png",
	"enemy_fall_2": "res://assets_static/enemies/fall_2.png",
	"enemy_laser_victim": "res://assets_anim/frames/enemies/laser_victim/frame_000.png",
	"background": "res://assets_static/background/garden.png",
	"start_background_1": "res://assets_static/background/start_screen_1.png",
	"start_background_2": "res://assets_static/background/start_screen_2.png",
	"start_background_3": "res://assets_static/background/start_screen_3.png",
}

const ANIM_KEYS := {
	"heart_producer": "plants/heart_producer",
	"wall_1": "plants/wall_1",
	"wall_2": "plants/wall_2",
	"wall_3": "plants/wall_3",
	"wall_4": "plants/wall_4",
	"bomb_idle": "plants/bomb_idle",
	"bomb_ready": "plants/bomb_ready",
	"melee_idle": "plants/melee_idle",
	"melee_attack": "plants/melee_attack",
	"shooter": "plants/shooter",
	"slow": "plants/slow",
	"cart_idle": "plants/cart_idle",
	"cart_run": "plants/cart_run",
	"enemy_flag": "enemies/flag",
	"enemy_shooter": "enemies/shooter",
	"enemy_tank": "enemies/tank",
	"enemy_fast": "enemies/fast",
	"enemy_tough": "enemies/tough",
	"enemy_laser": "enemies/laser",
	"enemy_dash": "enemies/dash",
	"plant_fall_1": "plants/fall_1",
	"plant_fall_2": "plants/fall_2",
	"enemy_fall_1": "enemies/fall_1",
	"enemy_fall_2": "enemies/fall_2",
	"enemy_laser_victim": "enemy_laser_victim",
	"background": "background/garden",
	"start_background_2": "start_background_2",
	"start_background_3": "start_background_3",
}

const FLIPPED_PLANT_TEXTURES := {
	"wall_2": true,
	"wall_4": true,
}

const PLANT_TYPES := {
	"heart_producer": {"name": "向日葵小白", "cost": 50, "hp": 300, "cooldown": 5.0, "kind": "producer"},
	"shooter": {"name": "坦克小白", "cost": 100, "hp": 300, "cooldown": 5.0, "kind": "shooter"},
	"wall": {"name": "贪吃坚果", "cost": 50, "hp": 3000, "cooldown": 12.0, "kind": "wall"},
	"bomb": {"name": "赖床炸弹", "cost": 150, "hp": 9999, "cooldown": 20.0, "kind": "bomb"},
	"melee": {"name": "哼哼小白", "cost": 150, "hp": 400, "cooldown": 8.0, "kind": "melee"},
	"slow": {"name": "小白蛋", "cost": 75, "hp": 300, "cooldown": 16.0, "kind": "slow"},
}

const ENEMY_TYPES := {
	"tough": {"name": "挠屁屁小棕", "hp": 200, "speed": 14.0, "damage": 36.0, "texture": "enemy_tough", "score": 20},
	"fast": {"name": "跑步小棕", "hp": 150, "speed": 32.0, "damage": 30.0, "texture": "enemy_fast", "score": 20},
	"tank": {"name": "气鼓鼓小棕", "hp": 1300, "speed": 9.0, "damage": 42.0, "texture": "enemy_tank", "score": 35},
	"flag": {"name": "旗帜小棕", "hp": 200, "speed": 17.0, "damage": 32.0, "texture": "enemy_flag", "score": 25},
	"shooter": {"name": "外星小棕", "hp": 200, "speed": 11.0, "damage": 18.0, "texture": "enemy_shooter", "score": 30},
	"laser": {"name": "激光小棕", "hp": 300, "speed": 10.0, "damage": 24.0, "texture": "enemy_laser", "score": 35},
	"dash": {"name": "突击小棕", "hp": 300, "speed": 36.0, "damage": 50.0, "texture": "enemy_dash", "score": 35},
}

var textures: Dictionary = {}
var chew_textures: Array[Texture2D] = []
var anim_manifest: Dictionary = {}
var anim_frames: Dictionary = {}
var anim_durations: Dictionary = {}
var chew_anim_keys: Array[String] = []
var end_game_chew_sprite: Sprite2D = null
var start_background_frame_cache: Dictionary = {}
var start_background_cache_order: Array[String] = []
var start_background_bgm_cache: Dictionary = {}
var battle_bgm_cache: Dictionary = {}

var hearts := DEVELOPER_HEARTS if DEVELOPER_MODE else HEART_START
var selected_plant := "heart_producer"
var plants: Array[Dictionary] = []
var enemies: Array[Dictionary] = []
var projectiles: Array[Dictionary] = []
var heart_pickups: Array[Dictionary] = []
var carts: Array[Dictionary] = []
var occupied := {}
var cooldowns := {}

var current_wave := 0
var wave_spawn_queue: Array[String] = []
var wave_spawn_timer := 0.0
var wave_transition_timer := 0.0
var wave_timeout_timer := 0.0
var total_waves := 10
var wave_in_progress := false
var game_won := false
var sky_heart_timer := 8.0
var big_wave_active := false
var big_wave_notice_timer := 0.0
var wave_time := 0.0
var start_screen_index := 0
var start_background_frame_index := 0
var start_background_timer := 0.0
var start_bgm_player: AudioStreamPlayer
var battle_bgm_player: AudioStreamPlayer
var unit_intro_open := false
var unit_intro_page := 0
var game_started := false
var game_over := false
var current_battle_bgm_index := -1
var message := "选择卡片，再点击草地放置。"

func _ready() -> void:
	randomize()
	start_screen_index = randi() % START_SCREEN_TEXTURE_KEYS.size()
	_setup_start_bgm_player()
	_setup_battle_bgm_player()
	_load_textures()
	_load_animation_manifest()
	_create_cards()
	set_process(true)
	_update_start_bgm()
	queue_redraw()

func _setup_start_bgm_player() -> void:
	start_bgm_player = AudioStreamPlayer.new()
	start_bgm_player.name = "StartBGM"
	start_bgm_player.max_polyphony = 1
	start_bgm_player.bus = "Master"
	add_child(start_bgm_player)

func _setup_battle_bgm_player() -> void:
	battle_bgm_player = AudioStreamPlayer.new()
	battle_bgm_player.name = "BattleBGM"
	battle_bgm_player.max_polyphony = 1
	battle_bgm_player.bus = "Master"
	add_child(battle_bgm_player)

func _get_start_bgm_stream(index: int) -> AudioStream:
	if index < 0 or index >= START_BACKGROUND_BGM_PATHS.size():
		return null
	if start_background_bgm_cache.has(index):
		return start_background_bgm_cache[index]
	var path := String(START_BACKGROUND_BGM_PATHS[index])
	var stream := load(path) as AudioStream
	if stream == null:
		push_warning("Missing start BGM: " + path)
		return null
	start_background_bgm_cache[index] = stream
	return stream

func _get_battle_bgm_stream(index: int) -> AudioStream:
	if index < 0 or index >= BATTLE_BGM_PATHS.size():
		return null
	if battle_bgm_cache.has(index):
		return battle_bgm_cache[index]
	var path := String(BATTLE_BGM_PATHS[index])
	var stream := load(path) as AudioStream
	if stream == null:
		push_warning("Missing battle BGM: " + path)
		return null
	battle_bgm_cache[index] = stream
	return stream

func _update_start_bgm() -> void:
	if game_started or start_bgm_player == null:
		if start_bgm_player != null and start_bgm_player.playing:
			start_bgm_player.stop()
		return
	var stream := _get_start_bgm_stream(start_screen_index)
	if stream == null:
		return
	if start_bgm_player.stream != stream:
		start_bgm_player.stop()
		start_bgm_player.stream = stream
	if not start_bgm_player.playing:
		start_bgm_player.play()

func _play_random_battle_bgm() -> void:
	if battle_bgm_player == null or BATTLE_BGM_PATHS.is_empty():
		return
	var next_index := randi() % BATTLE_BGM_PATHS.size()
	if BATTLE_BGM_PATHS.size() > 1 and next_index == current_battle_bgm_index:
		next_index = (next_index + 1 + (randi() % (BATTLE_BGM_PATHS.size() - 1))) % BATTLE_BGM_PATHS.size()
	var stream := _get_battle_bgm_stream(next_index)
	if stream == null:
		return
	current_battle_bgm_index = next_index
	battle_bgm_player.stop()
	battle_bgm_player.stream = stream
	battle_bgm_player.play()

func _stop_battle_bgm() -> void:
	if battle_bgm_player == null:
		return
	if battle_bgm_player.playing:
		battle_bgm_player.stop()
	battle_bgm_player.stream = null

func _load_textures() -> void:
	for key in TEXTURES.keys():
		var texture: Variant = _load_png_texture(String(TEXTURES[key]))
		if texture != null:
			textures[key] = texture
		else:
			push_warning("Missing texture: " + TEXTURES[key])
	_load_chew_textures()

func _load_png_texture(path: String) -> Variant:
	var tex = load(path)
	if tex is Texture2D:
		return tex
	push_warning("Could not load PNG: " + path)
	return null

func _load_animation_manifest() -> void:
	var file: FileAccess = FileAccess.open("res://assets_anim/manifest.json", FileAccess.READ)
	if file == null:
		push_warning("Missing animation manifest.")
		_register_start_background_anims()
		return
	var text := file.get_as_text()
	var parsed: Variant = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		push_warning("Invalid animation manifest.")
		_register_start_background_anims()
		return
	anim_manifest = parsed
	_register_start_background_anims()
	for key_variant in anim_manifest.keys():
		var key := String(key_variant)
		if key.begins_with("chew/"):
			chew_anim_keys.append(key)

func _register_start_background_anims() -> void:
	for key_variant in START_ANIM_KEYS.values():
		var anim_key := String(key_variant)
		if anim_manifest.has(anim_key):
			continue
		var frame_dir := "res://assets_anim/frames/" + anim_key
		var file_names: Array[String] = []
		for file_name in ResourceLoader.list_directory(frame_dir):
			if file_name.get_extension().to_lower() in ["png", "webp"]:
				file_names.append(file_name)
		file_names.sort_custom(func(a: String, b: String) -> bool:
			return a.naturalnocasecmp_to(b) < 0
		)
		var frame_paths: Array[String] = []
		var durations: Array[float] = []
		for file_name in file_names:
			frame_paths.append("assets_anim/frames/" + anim_key + "/" + file_name)
			durations.append(0.04)
		if not frame_paths.is_empty():
			anim_manifest[anim_key] = {"frames": frame_paths, "durations": durations, "loop": true}

func _get_anim_frames(anim_key: String) -> Array[Texture2D]:
	if anim_frames.has(anim_key):
		var cached_frames: Array[Texture2D] = anim_frames[anim_key]
		return cached_frames
	var frames: Array[Texture2D] = []
	if not anim_manifest.has(anim_key):
		anim_frames[anim_key] = frames
		return frames
	var entry: Dictionary = anim_manifest[anim_key]
	var frame_paths: Array = entry.get("frames", [])
	for path_variant in frame_paths:
		var path := "res://" + String(path_variant)
		var texture: Variant = _load_png_texture(path)
		if texture != null:
			frames.append(texture)
	anim_frames[anim_key] = frames
	return frames

func _get_anim_durations(anim_key: String) -> Array[float]:
	if anim_durations.has(anim_key):
		var cached_durations: Array[float] = anim_durations[anim_key]
		return cached_durations
	var durations: Array[float] = []
	if anim_manifest.has(anim_key):
		var entry: Dictionary = anim_manifest[anim_key]
		var raw: Array = entry.get("durations", [])
		for value_variant in raw:
			durations.append(float(value_variant))
	anim_durations[anim_key] = durations
	return durations

func _get_anim_frame_count(anim_key: String) -> int:
	if not anim_manifest.has(anim_key):
		return 0
	var entry: Dictionary = anim_manifest[anim_key]
	var frame_paths: Array = entry.get("frames", [])
	return frame_paths.size()

func _get_start_background_frame(anim_key: String, frame_index: int) -> Texture2D:
	if not anim_manifest.has(anim_key):
		return null
	var entry: Dictionary = anim_manifest[anim_key]
	var frame_paths: Array = entry.get("frames", [])
	if frame_paths.is_empty():
		return null
	var wrapped_index := frame_index % frame_paths.size()
	var cache_key := anim_key + ":" + str(wrapped_index)
	if start_background_frame_cache.has(cache_key):
		return start_background_frame_cache[cache_key]
	var path := "res://" + String(frame_paths[wrapped_index])
	var texture: Variant = _load_png_texture(path)
	if texture == null:
		return null
	start_background_frame_cache[cache_key] = texture
	start_background_cache_order.append(cache_key)
	_trim_start_background_frame_cache()
	return texture

func _trim_start_background_frame_cache() -> void:
	while start_background_cache_order.size() > START_BACKGROUND_FRAME_CACHE_LIMIT:
		var old_key := String(start_background_cache_order.pop_front())
		start_background_frame_cache.erase(old_key)

func _clear_start_background_frame_cache() -> void:
	start_background_frame_cache.clear()
	start_background_cache_order.clear()

func _play_anim(sprite: Sprite2D, anim_key: String, loop := true) -> void:
	if sprite == null or anim_key == "":
		return
	var frames: Array[Texture2D] = _get_anim_frames(anim_key)
	if frames.is_empty():
		return
	var durations: Array[float] = _get_anim_durations(anim_key)
	var animator_node: Node = sprite.get_node_or_null("FrameAnimator")
	var animator: FrameAnimator = animator_node as FrameAnimator
	if animator == null:
		animator = FrameAnimator.new()
		animator.name = "FrameAnimator"
		sprite.add_child(animator)
	animator.setup(sprite, frames, durations, loop)

func _play_texture_anim(sprite: Sprite2D, texture_key: String, loop := true) -> void:
	if ANIM_KEYS.has(texture_key):
		_play_anim(sprite, String(ANIM_KEYS[texture_key]), loop)

func _play_random_chew_anim(sprite: Sprite2D) -> void:
	if chew_anim_keys.is_empty():
		return
	var anim_key: String = chew_anim_keys[randi() % chew_anim_keys.size()]
	_play_anim(sprite, anim_key)

func _load_chew_textures() -> void:
	var root := "res://assets_static/chew"
	var dirs := DirAccess.open(root)
	if dirs == null:
		push_warning("Missing chew animation dir: " + root)
		return
	for group_name in dirs.get_directories():
		var group_path := root + "/" + group_name
		var group := DirAccess.open(group_path)
		if group == null:
			continue
		for file_name in group.get_files():
			var clean_name = file_name.replace(".import", "")
			if clean_name.get_extension().to_lower() == "png":
				var tex: Variant = _load_png_texture(group_path + "/" + clean_name)
				if tex:
					chew_textures.append(tex)

func _create_cards() -> void:
	var order: Array[String] = ["heart_producer", "shooter", "wall", "bomb", "melee", "slow"]
	var i := 0
	for plant_id in order:
		cooldowns[plant_id] = 0.0
		i += 1

func _create_carts() -> void:
	for row in ROWS:
		var sprite := Sprite2D.new()
		sprite.texture = textures.get("cart_idle")
		sprite.scale = CART_SCALE
		sprite.flip_h = false
		sprite.position = _cart_home_position(row)
		add_child(sprite)
		_play_texture_anim(sprite, "cart_idle")
		carts.append({"row": row, "active": false, "used": false, "x": sprite.position.x, "sprite": sprite})

func _process(delta: float) -> void:
	if not game_started:
		_update_start_background(delta)
		queue_redraw()
		return
	if DEVELOPER_MODE:
		hearts = DEVELOPER_HEARTS
	if game_over or game_won:
		queue_redraw()
		return
	wave_time += delta
	for key in cooldowns.keys():
		cooldowns[key] = max(0.0, cooldowns[key] - delta)
	_update_plants(delta)
	_update_enemies(delta)
	_update_projectiles(delta)
	_update_pickups(delta)
	_update_carts(delta)
	_spawn_logic(delta)
	
	# Natural hearts falling from sky (PvZ style)
	sky_heart_timer -= delta
	if sky_heart_timer <= 0.0:
		sky_heart_timer = randf_range(11.0, 16.0) # pvz natural sun interval
		var start_x := randf_range(250.0, 800.0)
		var target_y := randf_range(100.0, 420.0)
		_spawn_heart_pickup(Vector2(start_x, -40.0), target_y)
		
	queue_redraw()

func _input(event: InputEvent) -> void:
	if not game_started:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var pos := get_global_mouse_position()
			if unit_intro_open:
				if _unit_intro_back_rect().has_point(pos):
					unit_intro_open = false
					queue_redraw()
				elif _unit_intro_prev_rect().has_point(pos):
					_change_unit_intro_page(-1)
				elif _unit_intro_next_rect().has_point(pos):
					_change_unit_intro_page(1)
				return
			if _start_button_rect().has_point(pos):
				_start_game()
			elif _switch_button_rect().has_point(pos):
				_switch_start_background()
			elif _units_button_rect().has_point(pos):
				unit_intro_open = true
				queue_redraw()
			return
		if unit_intro_open and event is InputEventMouseButton and event.pressed:
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_change_unit_intro_page(-1)
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_change_unit_intro_page(1)
			return
		if event is InputEventKey and event.pressed and not event.echo:
			if unit_intro_open:
				if event.keycode == KEY_UP or event.keycode == KEY_PAGEUP or event.keycode == KEY_LEFT:
					_change_unit_intro_page(-1)
				elif event.keycode == KEY_DOWN or event.keycode == KEY_PAGEDOWN or event.keycode == KEY_RIGHT:
					_change_unit_intro_page(1)
				else:
					unit_intro_open = false
					queue_redraw()
					return
				queue_redraw()
				return
			_start_game()
			return
		return
	if game_over or game_won:
		if event is InputEventMouseButton and event.pressed:
			_restart()
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var pos := get_global_mouse_position()
		var card_id: String = _card_at(pos)
		if card_id != "":
			selected_plant = card_id
			message = "已选择：" + PLANT_TYPES[selected_plant]["name"]
			return
		var pickup_index: int = _pickup_at(pos)
		if pickup_index >= 0:
			_collect_pickup(pickup_index)
			return
		var cell: Vector2i = _cell_at(pos)
		if cell.x >= 0:
			_try_place(selected_plant, int(cell.x), int(cell.y))

func _start_game() -> void:
	if game_started:
		return
	game_started = true
	wave_time = 0.0
	current_wave = 0
	wave_spawn_queue = []
	wave_spawn_timer = 0.0
	wave_transition_timer = 0.0
	wave_timeout_timer = 0.0
	wave_in_progress = false
	game_won = false
	sky_heart_timer = 8.0
	big_wave_active = false
	big_wave_notice_timer = 0.0
	if start_bgm_player != null:
		start_bgm_player.stop()
		start_bgm_player.stream = null
	_stop_battle_bgm()
	_play_random_battle_bgm()
	unit_intro_open = false
	if DEVELOPER_MODE:
		hearts = DEVELOPER_HEARTS
	else:
		hearts = HEART_START
	_create_carts()
	message = "先布置防线，小棕还没这么快到。"
	queue_redraw()

func _update_start_background(delta: float) -> void:
	var texture_key: String = START_SCREEN_TEXTURE_KEYS[start_screen_index]
	if not START_ANIM_KEYS.has(texture_key):
		return
	var anim_key := String(START_ANIM_KEYS[texture_key])
	var frame_count := _get_anim_frame_count(anim_key)
	if frame_count <= 1:
		return
	var durations: Array[float] = _get_anim_durations(anim_key)
	var duration := 0.04
	if start_background_frame_index < durations.size():
		duration = max(0.016, durations[start_background_frame_index])
	start_background_timer += delta
	while start_background_timer >= duration:
		start_background_timer -= duration
		start_background_frame_index = (start_background_frame_index + 1) % frame_count
		if start_background_frame_index < durations.size():
			duration = max(0.016, durations[start_background_frame_index])

func _switch_start_background() -> void:
	start_screen_index = (start_screen_index + 1) % START_SCREEN_TEXTURE_KEYS.size()
	start_background_frame_index = 0
	start_background_timer = 0.0
	_clear_start_background_frame_cache()
	_update_start_bgm()
	queue_redraw()

func _try_place(plant_id: String, col: int, row: int) -> void:
	var key := Vector2i(col, row)
	var data: Dictionary = PLANT_TYPES[plant_id]
	if occupied.has(key):
		message = "这里已经有小白了。"
		return
	if hearts < data["cost"]:
		message = "爱心不够。"
		return
	if cooldowns[plant_id] > 0.0:
		message = data["name"] + " 还在休息。"
		return
	hearts -= data["cost"]
	cooldowns[plant_id] = data["cooldown"]
	_add_plant(plant_id, col, row)

func _add_plant(plant_id: String, col: int, row: int) -> void:
	var data: Dictionary = PLANT_TYPES[plant_id]
	var tex_key := plant_id
	if plant_id == "wall":
		tex_key = "wall_" + str(randi_range(1, 4))
	if plant_id == "bomb":
		tex_key = "bomb_idle"
	if plant_id == "melee":
		tex_key = "melee_idle"
	var sprite := Sprite2D.new()
	sprite.texture = textures.get(tex_key)
	sprite.position = _cell_center(col, row)
	sprite.scale = PLANT_SCALE
	sprite.flip_h = FLIPPED_PLANT_TEXTURES.has(tex_key)
	if plant_id == "shooter":
		sprite.flip_h = true
	add_child(sprite)
	_play_texture_anim(sprite, tex_key)
	var initial_timer := 0.0
	if plant_id == "heart_producer":
		initial_timer = 12.0 # First sun in 6 seconds (matches PvZ fast first sun)
	var plant := {
		"id": plant_id,
		"kind": data["kind"],
		"col": col,
		"row": row,
		"hp": float(data["hp"]),
		"max_hp": float(data["hp"]),
		"timer": initial_timer,
		"attack_timer": 0.0,
		"life_timer": 0.0,
		"anim_state": tex_key,
		"sprite": sprite,
		"chew_sprite": null,
	}
	plants.append(plant)
	occupied[Vector2i(col, row)] = plant
	message = "放置了 " + data["name"]

func _update_plants(delta: float) -> void:
	for i in range(plants.size() - 1, -1, -1):
		var plant: Dictionary = plants[i]
		if plant.get("special_state", "") == "laser_victim":
			plant["special_timer"] -= delta
			var victim_sprite: Sprite2D = plant["sprite"]
			if victim_sprite != null and is_instance_valid(victim_sprite):
				victim_sprite.position = _cell_center(plant["col"], plant["row"])
			if plant["special_timer"] <= 0.0:
				_remove_plant(i)
			continue
		plant["timer"] += delta
		plant["attack_timer"] -= delta
		var sprite: Sprite2D = plant["sprite"]
		sprite.position = _cell_center(plant["col"], plant["row"]) + Vector2(0, sin(plant["timer"] * 3.0) * 2.0)
		if plant["kind"] == "producer" and plant["timer"] >= 18.0:
			plant["timer"] = 0.0
			_spawn_heart_pickup(sprite.position + Vector2(randf_range(-28, 28), -54))
		elif plant["kind"] == "shooter":
			if plant["attack_timer"] <= 0.0 and _has_enemy_in_row(plant["row"], _cell_center(plant["col"], plant["row"]).x):
				plant["attack_timer"] = 1.35
				_spawn_projectile(plant["row"], sprite.position + Vector2(42, -8), 20, false)
		elif plant["kind"] == "melee":
			var target: Variant = _nearest_enemy_near_cell(plant["col"], plant["row"], 1.15)
			if target != null:
				if plant.get("anim_state", "") != "melee_attack":
					sprite.texture = textures.get("melee_attack", sprite.texture)
					sprite.flip_h = true
					_play_texture_anim(sprite, "melee_attack")
					plant["anim_state"] = "melee_attack"
				if plant["attack_timer"] <= 0.0:
					plant["attack_timer"] = 0.35
					_damage_enemy(target, 45)
			else:
				if plant.get("anim_state", "") != "melee_idle":
					sprite.texture = textures.get("melee_idle", sprite.texture)
					sprite.flip_h = false
					_play_texture_anim(sprite, "melee_idle")
					plant["anim_state"] = "melee_idle"
		elif plant["kind"] == "bomb":
			plant["life_timer"] += delta
			if plant["life_timer"] > 0.8:
				_explode(plant["col"], plant["row"], 1, 1800)
				_remove_plant(i)
				continue
		elif plant["kind"] == "slow":
			plant["life_timer"] += delta
			if plant["life_timer"] > 0.35:
				_explode_slow(plant["col"], plant["row"], 1, 6.0)
				_remove_plant(i)
				continue
		if plant["hp"] <= 0:
			_remove_plant(i)

func _update_enemies(delta: float) -> void:
	for i in range(enemies.size() - 1, -1, -1):
		var enemy: Dictionary = enemies[i]
		if enemy.get("special_state", "") == "laser_pending_remove":
			enemy["special_timer"] -= delta
			if enemy["special_timer"] <= 0.0:
				_remove_enemy(i)
			continue
		enemy["attack_timer"] -= delta
		enemy["slow_timer"] = max(0.0, enemy["slow_timer"] - delta)
		var sprite: Sprite2D = enemy["sprite"]
		var target: Variant = _plant_in_front(enemy)
		if enemy["id"] == "shooter":
			_update_shooter_enemy(enemy, delta)
		if target != null:
			if enemy["id"] == "laser" and not enemy.get("special_used", false):
				_convert_and_remove_laser_target(enemy, target, i)
				continue
			if enemy["id"] == "dash" and not enemy.get("special_used", false):
				_trigger_dash_strike(enemy, target, i)
				continue
			enemy["attacking"] = true
			enemy["target"] = target
			_update_enemy_attack_visual(enemy, target)
			if enemy["attack_timer"] <= 0.0:
				enemy["attack_timer"] = 0.5
				if enemy["id"] != "shooter":
					target["hp"] -= enemy["damage"]
		else:
			enemy["attacking"] = false
			_clear_enemy_chew(enemy)
			var speed: float = enemy["speed"]
			if enemy["slow_timer"] > 0.0:
				speed *= 0.45
			enemy["x"] -= speed * delta
			sprite.position.x = enemy["x"]
			sprite.position.y = _cell_center(0, enemy["row"]).y + sin(wave_time * 5.0 + enemy["row"]) * 2.0
		if enemy["hp"] <= 0:
			_remove_enemy(i)
			continue
		if enemy["x"] < float(GRID_X[0]) - 20.0:
			_trigger_cart_or_lose(enemy["row"])
			if enemy["x"] < -40:
				_game_over()

func _update_enemy_attack_visual(enemy: Dictionary, target: Dictionary) -> void:
	var slot: int = _attack_slot(enemy, target)
	var base: Vector2 = _cell_center(int(target["col"]), int(target["row"]))
	var target_size: Vector2 = _cell_size(int(target["col"]), int(target["row"]))
	enemy["sprite"].position = base + Vector2(target_size.x * 0.48, [-9, 9, -22, 22][slot % 4])
	if chew_textures.is_empty() and chew_anim_keys.is_empty():
		return
	if enemy["chew_sprite"] == null or not is_instance_valid(enemy["chew_sprite"]):
		var chew := Sprite2D.new()
		if not chew_textures.is_empty():
			chew.texture = chew_textures[randi() % chew_textures.size()]
		chew.scale = CHEW_SCALE
		chew.modulate.a = 0.72
		add_child(chew)
		_play_random_chew_anim(chew)
		enemy["chew_sprite"] = chew
		enemy["chew_change_timer"] = randf_range(1.1, 1.9)
	enemy["chew_change_timer"] -= get_process_delta_time()
	if enemy["chew_change_timer"] <= 0.0:
		if not chew_textures.is_empty():
			enemy["chew_sprite"].texture = chew_textures[randi() % chew_textures.size()]
		_play_random_chew_anim(enemy["chew_sprite"])
		enemy["chew_change_timer"] = randf_range(1.1, 1.9)
	var chew_sprite: Sprite2D = enemy["chew_sprite"]
	chew_sprite.position = base + Vector2(20, -20 + slot * 6) + Vector2(sin(wave_time * 9.0) * 2, cos(wave_time * 7.0) * 2)
	chew_sprite.rotation = sin(wave_time * 6.0) * 0.04

func _update_shooter_enemy(enemy: Dictionary, delta: float) -> void:
	var row := int(enemy["row"])
	if enemy["attack_timer"] > 0.0:
		return
	var target: Variant = _first_plant_in_row(row, float(enemy["x"]))
	if target == null:
		return
	enemy["attack_timer"] = 1.4
	_spawn_enemy_projectile(row, Vector2(float(enemy["x"]) - 14.0, _cell_center(0, row).y - 8.0), 20, false, true)

func _first_plant_in_row(row: int, enemy_x: float) -> Variant:
	var best: Variant = null
	var best_x := -1.0
	for plant in plants:
		if plant["row"] != row:
			continue
		if plant.get("special_state", "") == "laser_victim":
			continue
		var center_x := _cell_center(int(plant["col"]), int(plant["row"])).x
		if center_x < enemy_x and center_x > best_x:
			best = plant
			best_x = center_x
	return best

func _spawn_enemy_projectile(row: int, pos: Vector2, damage: int, slow: bool, leftward: bool) -> void:
	var dot := ColorRect.new()
	dot.size = Vector2(16, 16)
	dot.position = pos
	dot.color = Color(0.40, 0.92, 0.76, 0.95)
	add_child(dot)
	projectiles.append({
		"row": row,
		"x": pos.x,
		"node": dot,
		"damage": damage,
		"speed": -240.0 if leftward else 240.0,
		"slow": slow,
		"enemy": true,
	})

func _convert_and_remove_laser_target(enemy: Dictionary, target: Dictionary, index: int) -> void:
	enemy["special_used"] = true
	var target_sprite: Sprite2D = target["sprite"]
	if target_sprite != null and is_instance_valid(target_sprite):
		target_sprite.texture = textures.get("enemy_laser_victim", target_sprite.texture)
		target_sprite.flip_h = true
		target_sprite.z_index = 25
		_play_texture_anim(target_sprite, "enemy_laser_victim", false)
	target["special_state"] = "laser_victim"
	target["special_timer"] = LASER_VICTIM_DURATION
	target["hp"] = 999999.0
	enemy["special_state"] = "laser_pending_remove"
	enemy["special_timer"] = LASER_VICTIM_DURATION
	enemy["sprite"].z_index = 24
	enemy["sprite"].position = _cell_center(int(target["col"]), int(target["row"]))

func _trigger_dash_strike(enemy: Dictionary, target: Dictionary, index: int) -> void:
	enemy["special_used"] = true
	target["hp"] -= 9999
	_remove_enemy(index)

func _attack_slot(enemy: Dictionary, target: Dictionary) -> int:
	var slot := 0
	for other in enemies:
		if other == enemy:
			return slot
		if other.get("target") == target and other.get("attacking", false):
			slot += 1
	return slot

func _clear_enemy_chew(enemy: Dictionary) -> void:
	if enemy["chew_sprite"] != null and is_instance_valid(enemy["chew_sprite"]):
		enemy["chew_sprite"].queue_free()
	enemy["chew_sprite"] = null
	enemy["target"] = null

func _update_projectiles(delta: float) -> void:
	for i in range(projectiles.size() - 1, -1, -1):
		var p: Dictionary = projectiles[i]
		p["x"] += p["speed"] * delta
		var node: Control = p["node"]
		node.position.x = p["x"]
		if p.get("enemy", false):
			var hit_plant: Variant = _plant_hit_by_projectile(p)
			if hit_plant != null:
				hit_plant["hp"] -= p["damage"]
				node.queue_free()
				projectiles.remove_at(i)
			elif p["x"] < -40:
				node.queue_free()
				projectiles.remove_at(i)
		else:
			var hit: Variant = _enemy_hit_by_projectile(p)
			if hit != null:
				_damage_enemy(hit, p["damage"])
				if p["slow"]:
					hit["slow_timer"] = 5.0
				node.queue_free()
				projectiles.remove_at(i)
			elif p["x"] > 900:
				node.queue_free()
				projectiles.remove_at(i)

func _spawn_projectile(row: int, pos: Vector2, damage: int, slow: bool) -> void:
	var dot := ColorRect.new()
	dot.size = Vector2(18, 18)
	dot.position = pos
	dot.color = Color(0.55, 0.86, 1.0, 0.92) if slow else Color(1.0, 0.74, 0.88, 0.95)
	add_child(dot)
	projectiles.append({"row": row, "x": pos.x, "node": dot, "damage": damage, "speed": 260.0, "slow": slow})

func _plant_hit_by_projectile(p: Dictionary) -> Variant:
	for plant in plants:
		if plant["row"] != p["row"]:
			continue
		if abs(_cell_center(int(plant["col"]), int(plant["row"])).x - p["x"]) < 38:
			return plant
	return null

func _spawn_heart_pickup(pos: Vector2, target_y := -1.0) -> void:
	var label := Label.new()
	label.text = "♥"
	label.add_theme_font_size_override("font_size", 34)
	label.modulate = Color(1.0, 0.32, 0.52)
	label.position = pos
	add_child(label)
	heart_pickups.append({
		"node": label,
		"pos": pos,
		"target_y": target_y,
		"age": 0.0,
		"value": HEART_DROP_VALUE
	})

func _update_pickups(delta: float) -> void:
	for i in range(heart_pickups.size() - 1, -1, -1):
		var p: Dictionary = heart_pickups[i]
		p["age"] += delta
		if p["age"] >= HEART_PICKUP_LIFETIME or not is_instance_valid(p["node"]):
			if is_instance_valid(p["node"]):
				p["node"].queue_free()
			heart_pickups.remove_at(i)
			continue
		if p.get("target_y", -1.0) > 0.0 and p["pos"].y < p["target_y"]:
			p["pos"].y = min(p["target_y"], p["pos"].y + 80.0 * delta)
			p["node"].position = p["pos"]
		else:
			p["node"].position = p["pos"] + Vector2(0, sin(p["age"] * 3.0) * 5)

func _pickup_at(pos: Vector2) -> int:
	for i in heart_pickups.size():
		var p: Dictionary = heart_pickups[i]
		var pickup_node: Control = p["node"]
		var rect: Rect2 = Rect2(pickup_node.position, Vector2(46, 46))
		if rect.has_point(pos):
			return i
	return -1

func _collect_pickup(index: int) -> void:
	var p: Dictionary = heart_pickups[index]
	hearts += p["value"]
	p["node"].queue_free()
	heart_pickups.remove_at(index)

func _get_enemies_for_wave(wave: int) -> Array[String]:
	var list: Array[String] = []
	match wave:
		1:
			list = ["tough"]
		2:
			list = ["tough", "tough"]
		3:
			list = ["tough", "fast", "tough"]
		4:
			list = ["tough", "fast", "tank", "fast"]
		5:
			# Flag wave
			list = ["flag", "tough", "fast", "tank", "shooter", "tough"]
		6:
			list = ["tough", "fast", "shooter", "shooter", "fast"]
		7:
			list = ["tough", "fast", "shooter", "laser", "tough", "shooter"]
		8:
			list = ["tough", "fast", "shooter", "laser", "dash", "laser"]
		9:
			list = ["tough", "fast", "tank", "shooter", "laser", "dash", "tough", "fast", "laser"]
		10:
			# Final wave
			list = ["flag", "tough", "fast", "tank", "shooter", "laser", "dash", "tank", "shooter", "laser", "dash", "tough", "fast", "tank", "shooter", "laser", "dash"]
		_:
			list = ["tough", "tough", "fast"]
	if list.has("flag"):
		list.erase("flag")
		list.shuffle()
		list.insert(0, "flag")
	else:
		list.shuffle()
	return list

func _start_wave(wave: int) -> void:
	wave_in_progress = true
	wave_timeout_timer = 0.0
	wave_spawn_queue = _get_enemies_for_wave(wave)
	if wave == 5 or wave == 10:
		big_wave_active = true
		big_wave_notice_timer = 4.0
		if wave == 10:
			message = "最后一波小棕正在接近！"
		else:
			message = "一大波小棕正在接近！"
		wave_spawn_timer = 2.5 # Wait a bit before spawning
	else:
		big_wave_active = false
		message = "第 " + str(wave) + " 波小棕来袭。"
		wave_spawn_timer = 0.5

func _spawn_logic(delta: float) -> void:
	if big_wave_notice_timer > 0.0:
		big_wave_notice_timer = max(0.0, big_wave_notice_timer - delta)

	if wave_time < EARLY_GAME_GRACE_TIME:
		var remain := int(ceil(EARLY_GAME_GRACE_TIME - wave_time))
		if remain > 0:
			message = "小棕还有 " + str(remain) + " 秒到达。"
		return

	if current_wave == 0:
		current_wave = 1
		wave_transition_timer = 0.0
		wave_in_progress = false

	if not wave_in_progress:
		if wave_transition_timer > 0.0:
			wave_transition_timer -= delta
			message = "下一波小棕将在 " + str(int(ceil(wave_transition_timer))) + " 秒后开始。"
			if wave_transition_timer <= 0.0:
				_start_wave(current_wave)
		else:
			_start_wave(current_wave)
	else:
		wave_timeout_timer += delta
		if not wave_spawn_queue.is_empty():
			wave_spawn_timer -= delta
			if wave_spawn_timer <= 0.0:
				var enemy_id: String = wave_spawn_queue.pop_back()
				var row: int = randi() % ROWS
				var start_x: float = 835.0 + randf_range(-15.0, 15.0)
				_spawn_enemy(enemy_id, row, start_x)
				if current_wave == 5 or current_wave == 10:
					wave_spawn_timer = randf_range(0.6, 1.2)
				else:
					wave_spawn_timer = randf_range(1.5, 3.0)
		if wave_spawn_queue.is_empty() and enemies.is_empty() or wave_timeout_timer >= 50.0:
			wave_in_progress = false
			if current_wave >= total_waves:
				game_won = true
				_stop_battle_bgm()
				message = "完美防守！小棕全都被击退了。"
				_show_end_game_chew()
			else:
				current_wave += 1
				wave_transition_timer = 6.0
				big_wave_active = false

func _spawn_developer_enemy_set() -> void:
	var enemy_order: Array[String] = ["tough", "fast", "tank", "flag", "shooter", "laser", "dash"]
	for i in enemy_order.size():
		var row := i % ROWS
		var enemy_id := enemy_order[i]
		_spawn_enemy(enemy_id, row, 835.0 + float(i / ROWS) * 76.0)

func _spawn_enemy(enemy_id: String, row: int, start_x := 835.0) -> void:
	var data: Dictionary = ENEMY_TYPES[enemy_id]
	var sprite := Sprite2D.new()
	sprite.texture = textures.get(data["texture"])
	sprite.scale = ENEMY_SCALE
	sprite.flip_h = enemy_id != "laser"
	sprite.position = Vector2(start_x, _cell_center(0, row).y)
	add_child(sprite)
	_play_texture_anim(sprite, String(data["texture"]))
	enemies.append({
		"id": enemy_id,
		"row": row,
		"x": start_x,
		"hp": float(data["hp"]),
		"speed": float(data["speed"]),
		"damage": float(data["damage"]),
		"attack_timer": 0.0,
		"slow_timer": 0.0,
		"attacking": false,
		"target": null,
		"chew_sprite": null,
		"chew_change_timer": 0.0,
		"special_used": false,
		"sprite": sprite,
	})

func _plant_in_front(enemy: Dictionary) -> Variant:
	for plant in plants:
		if plant["row"] != enemy["row"]:
			continue
		if plant.get("special_state", "") == "laser_victim":
			continue
		var center: float = _cell_center(int(plant["col"]), int(plant["row"])).x
		if enemy["x"] <= center + 58 and enemy["x"] >= center - 26:
			return plant
	return null

func _has_enemy_in_row(row: int, min_x: float) -> bool:
	for enemy in enemies:
		if enemy["row"] == row and enemy["x"] > min_x:
			return true
	return false

func _nearest_enemy_near_cell(col: int, row: int, range_cells: float) -> Variant:
	var center: float = _cell_center(col, row).x
	var best = null
	var best_dist := 99999.0
	for enemy in enemies:
		if enemy["row"] != row:
			continue
		var dist: float = abs(enemy["x"] - center) / float(CELL_W)
		if dist <= range_cells and dist < best_dist:
			best = enemy
			best_dist = dist
	return best

func _enemy_hit_by_projectile(p: Dictionary) -> Variant:
	for enemy in enemies:
		if enemy["row"] != p["row"]:
			continue
		if abs(enemy["x"] - p["x"]) < 38:
			return enemy
	return null

func _damage_enemy(enemy: Dictionary, amount: int) -> void:
	enemy["hp"] -= amount
	var sprite: Sprite2D = enemy["sprite"]
	sprite.modulate = Color(1.0, 0.78, 0.84)
	var tween := create_tween()
	tween.tween_property(sprite, "modulate", Color.WHITE, 0.08)

func _explode(col: int, row: int, radius: int, damage: int) -> void:
	var center: Vector2 = _cell_center(col, row)
	_spawn_pop_text(center, "砰!")
	for enemy in enemies:
		var e_col: int = _col_from_x(float(enemy["x"]))
		if abs(e_col - col) <= radius and abs(enemy["row"] - row) <= radius:
			enemy["hp"] -= damage

func _explode_slow(col: int, row: int, radius: int, duration: float) -> void:
	var center: Vector2 = _cell_center(col, row)
	_spawn_pop_text(center, "冷冷!")
	for enemy in enemies:
		var e_col: int = _col_from_x(float(enemy["x"]))
		if abs(e_col - col) <= radius and abs(enemy["row"] - row) <= radius:
			enemy["slow_timer"] = duration

func _spawn_pop_text(pos: Vector2, text: String) -> void:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 28)
	label.modulate = Color(1.0, 0.25, 0.48)
	label.position = pos + Vector2(-24, -60)
	add_child(label)
	var tween := create_tween()
	tween.tween_property(label, "position", label.position + Vector2(0, -30), 0.45)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 0.45)
	tween.tween_callback(label.queue_free)

func _remove_plant(index: int) -> void:
	var plant: Dictionary = plants[index]
	occupied.erase(Vector2i(plant["col"], plant["row"]))
	if plant["chew_sprite"] != null and is_instance_valid(plant["chew_sprite"]):
		plant["chew_sprite"].queue_free()
	if plant.get("special_state", "") == "laser_victim":
		if plant["sprite"] != null and is_instance_valid(plant["sprite"]):
			plant["sprite"].queue_free()
		plants.remove_at(index)
		return
	_play_defeat_sequence(plant["sprite"], "plant_fall_1", "plant_fall_2", false, true)
	plants.remove_at(index)

func _remove_enemy(index: int) -> void:
	var enemy: Dictionary = enemies[index]
	_clear_enemy_chew(enemy)
	if enemy.get("special_state", "") == "laser_pending_remove":
		if enemy["sprite"] != null and is_instance_valid(enemy["sprite"]):
			enemy["sprite"].queue_free()
		enemies.remove_at(index)
		return
	_play_defeat_sequence(enemy["sprite"], "enemy_fall_1", "enemy_fall_2", false, true)
	enemies.remove_at(index)

func _play_defeat_sequence(sprite: Sprite2D, fall_1_key: String, fall_2_key: String, fall_1_flip_h: bool, fall_2_flip_h: bool) -> void:
	if sprite == null or not is_instance_valid(sprite):
		return
	sprite.z_index = 20
	sprite.flip_h = fall_1_flip_h
	sprite.texture = textures.get(fall_1_key, sprite.texture)
	_play_texture_anim(sprite, fall_1_key, false)
	var tween := create_tween()
	tween.tween_interval(0.45)
	tween.tween_callback(func() -> void:
		if not is_instance_valid(sprite):
			return
		sprite.flip_h = fall_2_flip_h
		sprite.texture = textures.get(fall_2_key, sprite.texture)
		_play_texture_anim(sprite, fall_2_key, false)
	)
	tween.tween_interval(0.65)
	tween.tween_property(sprite, "modulate:a", 0.0, 0.25)
	tween.tween_callback(func() -> void:
		if is_instance_valid(sprite):
			sprite.queue_free()
	)

func _update_carts(delta: float) -> void:
	for cart in carts:
		if cart["active"]:
			cart["x"] += 560 * delta
			cart["sprite"].texture = textures.get("cart_run", cart["sprite"].texture)
			cart["sprite"].flip_h = true
			cart["sprite"].position.x = cart["x"]
			for enemy in enemies:
				if enemy["row"] == cart["row"] and abs(enemy["x"] - cart["x"]) < 54:
					enemy["hp"] = 0
			if cart["x"] > 900:
				cart["active"] = false
				cart["sprite"].queue_free()

func _trigger_cart_or_lose(row: int) -> void:
	for cart in carts:
		if cart["row"] == row and not cart["used"]:
			cart["used"] = true
			cart["active"] = true
			cart["sprite"].flip_h = true
			_play_texture_anim(cart["sprite"], "cart_run")
			message = "奔跑小白启动！"
			return

func _show_end_game_chew() -> void:
	if chew_textures.is_empty() and chew_anim_keys.is_empty():
		return
	if end_game_chew_sprite != null and is_instance_valid(end_game_chew_sprite):
		return
	var chew := Sprite2D.new()
	if not chew_textures.is_empty():
		chew.texture = chew_textures[randi() % chew_textures.size()]
	chew.scale = CHEW_SCALE * 1.5
	chew.position = Vector2(VIEWPORT_SIZE.x * 0.5, VIEWPORT_SIZE.y * 0.5 + 50.0)
	chew.z_index = 100
	add_child(chew)
	_play_random_chew_anim(chew)
	end_game_chew_sprite = chew

func _game_over() -> void:
	game_over = true
	_stop_battle_bgm()
	message = "花园被黏糊占领啦。点击重开。"
	_show_end_game_chew()

func _restart() -> void:
	_stop_battle_bgm()
	get_tree().reload_current_scene()

func _draw() -> void:
	if not game_started:
		_draw_start_screen()
		return
	_draw_background()
	_draw_grid()
	_draw_ui()
	if game_over:
		_draw_game_over_screen()
	elif game_won:
		_draw_victory_screen()

func _draw_start_screen() -> void:
	var viewport_rect := Rect2(Vector2.ZERO, VIEWPORT_SIZE)
	var texture_key: String = START_SCREEN_TEXTURE_KEYS[start_screen_index]
	var frame_texture: Texture2D = _current_start_background_texture(texture_key)
	if frame_texture != null:
		_draw_texture_cover(frame_texture, viewport_rect)
	elif textures.has(texture_key):
		_draw_texture_cover(textures[texture_key], viewport_rect)
	else:
		draw_rect(viewport_rect, Color(0.55, 0.76, 0.66))
	draw_rect(viewport_rect, START_OVERLAY_COLORS[start_screen_index])
	_draw_shadowed_string(START_TITLE_POSITIONS[start_screen_index], "小白大战小棕", 46, START_TITLE_COLORS[start_screen_index])
	_draw_shadowed_string(START_SUBTITLE_POSITIONS[start_screen_index], "黏糊小猫版", 22, START_SUBTITLE_COLORS[start_screen_index])
	var button_rect := _start_button_rect()
	draw_rect(button_rect, START_BUTTON_COLORS[start_screen_index])
	draw_rect(button_rect, START_BUTTON_BORDER_COLORS[start_screen_index], false, 3)
	_draw_shadowed_string(
		button_rect.position + Vector2(0, 39),
		"开始游戏",
		28,
		START_BUTTON_TEXT_COLORS[start_screen_index],
		HORIZONTAL_ALIGNMENT_CENTER,
		button_rect.size.x
	)

	_draw_start_small_button(_switch_button_rect(), "切换壁纸")
	_draw_start_small_button(_units_button_rect(), "小猫介绍")
	if unit_intro_open:
		_draw_unit_intro()

func _start_button_rect() -> Rect2:
	return START_BUTTON_RECTS[start_screen_index]

func _switch_button_rect() -> Rect2:
	return START_SWITCH_BUTTON_RECTS[start_screen_index]

func _units_button_rect() -> Rect2:
	return START_UNITS_BUTTON_RECTS[start_screen_index]

func _unit_intro_back_rect() -> Rect2:
	return Rect2(676, 434, 104, 34)

func _unit_intro_prev_rect() -> Rect2:
	return Rect2(454, 434, 88, 34)

func _unit_intro_next_rect() -> Rect2:
	return Rect2(560, 434, 88, 34)

func _current_start_background_texture(texture_key: String) -> Texture2D:
	if not START_ANIM_KEYS.has(texture_key):
		return null
	return _get_start_background_frame(String(START_ANIM_KEYS[texture_key]), start_background_frame_index)

func _draw_start_small_button(rect: Rect2, text: String) -> void:
	draw_rect(rect, Color(0.08, 0.09, 0.12, 0.48))
	draw_rect(rect, Color(1.0, 1.0, 1.0, 0.60), false, 2)
	_draw_shadowed_string(rect.position + Vector2(0, 23), text, 16, Color(1.0, 0.98, 0.90), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x)

func _change_unit_intro_page(delta: int) -> void:
	var page_count := _unit_intro_page_count()
	unit_intro_page = clampi(unit_intro_page + delta, 0, max(0, page_count - 1))
	queue_redraw()

func _unit_intro_page_count() -> int:
	return int(ceil(float(UNIT_INTRO_ITEMS.size()) / 2.0))

func _draw_unit_intro() -> void:
	var panel := Rect2(42, 36, 762, 430)
	draw_rect(Rect2(Vector2.ZERO, VIEWPORT_SIZE), Color(0.0, 0.0, 0.0, 0.48))
	draw_rect(panel, Color(0.98, 0.94, 0.84, 0.96))
	draw_rect(panel, Color(0.32, 0.22, 0.14, 0.85), false, 3)
	draw_string(ThemeDB.fallback_font, Vector2(66, 78), "小猫介绍", HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color(0.24, 0.16, 0.10))
	var page_count := _unit_intro_page_count()
	draw_string(ThemeDB.fallback_font, Vector2(66, 104), "小白负责防守花园，小棕负责进攻捣乱。", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.35, 0.26, 0.18))
	draw_string(ThemeDB.fallback_font, Vector2(672, 104), str(unit_intro_page + 1) + "/" + str(page_count), HORIZONTAL_ALIGNMENT_RIGHT, 108, 16, Color(0.35, 0.26, 0.18))
	var back_rect := _unit_intro_back_rect()
	var prev_rect := _unit_intro_prev_rect()
	var next_rect := _unit_intro_next_rect()
	_draw_unit_intro_nav_button(prev_rect, "上一页", unit_intro_page > 0)
	_draw_unit_intro_nav_button(next_rect, "下一页", unit_intro_page < page_count - 1)
	_draw_unit_intro_nav_button(back_rect, "返回", true)
	var start_index := unit_intro_page * 2
	for local_index in 2:
		var item_index := start_index + local_index
		if item_index >= UNIT_INTRO_ITEMS.size():
			break
		var item: Dictionary = UNIT_INTRO_ITEMS[item_index]
		var rect := Rect2(66 + local_index * 360, 126, 332, 272)
		_draw_unit_intro_card(rect, item)

func _draw_unit_intro_nav_button(rect: Rect2, text: String, enabled: bool) -> void:
	var fill := Color(0.38, 0.25, 0.16, 0.92) if enabled else Color(0.35, 0.32, 0.28, 0.58)
	draw_rect(rect, fill)
	draw_rect(rect, Color(0.12, 0.08, 0.05, 0.80), false, 2)
	_draw_shadowed_string(rect.position + Vector2(0, 24), text, 18, Color(1.0, 0.96, 0.82), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x)

func _draw_unit_intro_card(rect: Rect2, item: Dictionary) -> void:
	var is_defender: bool = item["type"] == "防御"
	var unit_id: String = item["id"]
	var unit_data: Dictionary = PLANT_TYPES[unit_id] if is_defender else ENEMY_TYPES[unit_id]
	var accent := Color(0.94, 0.58, 0.30) if is_defender else Color(0.54, 0.62, 0.88)
	draw_rect(rect, Color(1.0, 0.98, 0.91, 0.92))
	draw_rect(rect, accent, false, 2)
	var texture_key: String = _plant_card_texture_key(unit_id) if is_defender else unit_data["texture"]
	var flip_h: bool = unit_id == "shooter" if is_defender else unit_id != "laser"
	_draw_unit_portrait(Rect2(rect.position + Vector2(80, 18), Vector2(172, 112)), texture_key, flip_h)
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(16, 154), unit_data["name"], HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 32, 22, Color(0.18, 0.16, 0.12))
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(16, 180), String(item["type"]) + " / " + String(item["role"]), HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 32, 14, accent.darkened(0.35))
	var stats := "耐久 %d" % unit_data["hp"]
	if is_defender:
		stats = "费用 %d  %s  冷却 %s 秒" % [unit_data["cost"], stats, str(unit_data["cooldown"])]
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(16, 202), stats, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 32, 13, Color(0.30, 0.26, 0.20))
	_draw_wrapped_text(rect.position + Vector2(18, 225), String(item["desc"]), rect.size.x - 36, 3, 13, Color(0.27, 0.24, 0.19))
	_draw_wrapped_text(rect.position + Vector2(18, 258), "“" + String(item["quote"]) + "”", rect.size.x - 36, 2, 12, Color(0.48, 0.24, 0.32))

func _draw_unit_portrait(rect: Rect2, texture_key: String, flip_h := false) -> void:
	draw_rect(rect, Color(1.0, 1.0, 1.0, 0.34))
	draw_rect(rect, Color(0.24, 0.18, 0.12, 0.22), false, 1)
	if not textures.has(texture_key):
		return
	var tex: Texture2D = textures[texture_key]
	var tex_size := tex.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return
	var fit: float = min(rect.size.x / tex_size.x, rect.size.y / tex_size.y) * 0.88
	var draw_size: Vector2 = tex_size * fit
	var draw_rect := Rect2(rect.position + (rect.size - draw_size) * 0.5, draw_size)
	if flip_h:
		draw_set_transform(draw_rect.position + Vector2(draw_rect.size.x, 0.0), 0.0, Vector2(-1.0, 1.0))
		draw_texture_rect(tex, Rect2(Vector2.ZERO, draw_rect.size), false)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	else:
		draw_texture_rect(tex, draw_rect, false)

func _draw_wrapped_text(pos: Vector2, text: String, width: float, max_lines: int, font_size: int, color: Color) -> void:
	var lines := _wrap_text_lines(text, width, font_size, max_lines)
	for i in lines.size():
		draw_string(ThemeDB.fallback_font, pos + Vector2(0, i * (font_size + 3)), lines[i], HORIZONTAL_ALIGNMENT_LEFT, width, font_size, color)

func _wrap_text_lines(text: String, width: float, font_size: int, max_lines: int) -> Array[String]:
	var lines: Array[String] = []
	var current := ""
	for i in text.length():
		var ch := text.substr(i, 1)
		var candidate := current + ch
		if ThemeDB.fallback_font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x <= width or current == "":
			current = candidate
		else:
			lines.append(current)
			current = ch
			if lines.size() >= max_lines:
				break
	if lines.size() < max_lines and current != "":
		lines.append(current)
	return lines

func _plant_card_texture_key(plant_id: String) -> String:
	if plant_id == "wall":
		return "wall_1"
	if plant_id == "bomb":
		return "bomb_idle"
	if plant_id == "melee":
		return "melee_idle"
	return plant_id

func _draw_shadowed_string(pos: Vector2, text: String, font_size: int, color: Color, alignment := HORIZONTAL_ALIGNMENT_LEFT, width := -1.0) -> void:
	draw_string(ThemeDB.fallback_font, pos + Vector2(2, 2), text, alignment, width, font_size, Color(0.0, 0.0, 0.0, 0.58))
	draw_string(ThemeDB.fallback_font, pos, text, alignment, width, font_size, color)

func _draw_texture_cover(tex: Texture2D, target_rect: Rect2) -> void:
	var tex_size := tex.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return
	var target_aspect := target_rect.size.x / target_rect.size.y
	var texture_aspect := tex_size.x / tex_size.y
	var source_rect := Rect2(Vector2.ZERO, tex_size)
	if texture_aspect > target_aspect:
		var source_width := tex_size.y * target_aspect
		source_rect.position.x = (tex_size.x - source_width) * 0.5
		source_rect.size.x = source_width
	else:
		var source_height := tex_size.x / target_aspect
		source_rect.position.y = (tex_size.y - source_height) * 0.5
		source_rect.size.y = source_height
	draw_texture_rect_region(tex, target_rect, source_rect)

func _draw_background() -> void:
	if textures.has("background"):
		var tex: Texture2D = textures["background"]
		draw_texture_rect(tex, Rect2(Vector2.ZERO, VIEWPORT_SIZE), false, Color.WHITE)

func _draw_grid() -> void:
	pass

func _draw_ui() -> void:
	draw_rect(Rect2(8, 14, 176, 456), Color(1.0, 0.96, 0.86, 0.68))
	draw_rect(Rect2(8, 14, 176, 456), Color(0.55, 0.32, 0.24, 0.38), false, 2)
	draw_string(ThemeDB.fallback_font, Vector2(18, 42), "爱心: " + str(hearts), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color(0.95, 0.2, 0.38))
	draw_string(ThemeDB.fallback_font, Vector2(18, 70), message, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(0.20, 0.30, 0.28))
	if big_wave_notice_timer > 0.0:
		var warning_rect := Rect2(236, 20, 374, 46)
		draw_rect(warning_rect, Color(0.82, 0.18, 0.22, 0.86), true)
		draw_rect(warning_rect, Color(1.0, 0.95, 0.80, 0.92), false, 3)
		var txt := "最后一波小棕正在接近！" if current_wave == 10 else "一大波小棕正在接近！"
		_draw_shadowed_string(
			warning_rect.position + Vector2(0, 31),
			txt,
			26,
			Color(1.0, 0.97, 0.88),
			HORIZONTAL_ALIGNMENT_CENTER,
			warning_rect.size.x
		)
	var order: Array[String] = ["heart_producer", "shooter", "wall", "bomb", "melee", "slow"]
	for i in order.size():
		var id: String = order[i]
		var y: int = CARD_Y + i * (CARD_H + CARD_GAP)
		var rect: Rect2 = Rect2(CARD_X, y, CARD_W, CARD_H)
		var affordable: bool = hearts >= int(PLANT_TYPES[id]["cost"]) and float(cooldowns[id]) <= 0.0
		var fill: Color = Color(1.0, 0.91, 0.95) if affordable else Color(0.80, 0.80, 0.80)
		if selected_plant == id:
			fill = Color(1.0, 0.76, 0.84)
		draw_rect(rect, fill)
		draw_rect(rect, Color(0.55, 0.28, 0.35), false, 2)
		_draw_unit_portrait(Rect2(rect.position + Vector2(5, 5), Vector2(38, 38)), _plant_card_texture_key(id), id == "shooter")
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(47, 19), PLANT_TYPES[id]["name"], HORIZONTAL_ALIGNMENT_LEFT, 72, 12, Color(0.20, 0.22, 0.20))
		draw_string(ThemeDB.fallback_font, rect.position + Vector2(48, 39), "♥" + str(PLANT_TYPES[id]["cost"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.88, 0.15, 0.32))
		if cooldowns[id] > 0.0:
			draw_rect(rect, Color(0, 0, 0, 0.28))
			draw_string(ThemeDB.fallback_font, rect.position + Vector2(68, 31), str(int(ceil(cooldowns[id]))), HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color.WHITE)

	# Draw level progress bar (PvZ style)
	if game_started and not game_over and not game_won and current_wave > 0:
		var bar_x := 560.0
		var bar_y := 18.0
		var bar_w := 240.0
		var bar_h := 16.0
		var progress := float(current_wave - 1) / float(total_waves)
		var wave_progress := 0.0
		var wave_enemies := _get_enemies_for_wave(current_wave)
		var total_enemies_in_wave := float(wave_enemies.size())
		if total_enemies_in_wave > 0.0:
			var remaining := float(wave_spawn_queue.size() + enemies.size())
			var defeated: float = max(0.0, total_enemies_in_wave - remaining)
			wave_progress = (defeated / total_enemies_in_wave) * (1.0 / float(total_waves))
		var total_progress: float = progress + wave_progress
		total_progress = clampf(total_progress, 0.0, 1.0)
		draw_rect(Rect2(bar_x, bar_y, bar_w, bar_h), Color(0.20, 0.16, 0.12, 0.85))
		draw_rect(Rect2(bar_x, bar_y, bar_w, bar_h), Color(0.12, 0.08, 0.06), false, 2)
		if total_progress > 0.0:
			draw_rect(Rect2(bar_x + 2, bar_y + 2, (bar_w - 4) * total_progress, bar_h - 4), Color(1.0, 0.45, 0.62, 0.9))
		
		# Flag 1 at 50%
		var flag5_x := bar_x + bar_w * 0.5
		draw_line(Vector2(flag5_x, bar_y), Vector2(flag5_x, bar_y + bar_h), Color(0.85, 0.15, 0.22), 2)
		var flag5_poly := PackedVector2Array([
			Vector2(flag5_x, bar_y + 1),
			Vector2(flag5_x - 10, bar_y + 4),
			Vector2(flag5_x, bar_y + 7)
		])
		draw_polygon(flag5_poly, [Color(0.85, 0.15, 0.22)])
		
		# Flag 2 at 100%
		var flag10_x := bar_x + bar_w - 2
		draw_line(Vector2(flag10_x, bar_y), Vector2(flag10_x, bar_y + bar_h), Color(0.85, 0.15, 0.22), 2)
		var flag10_poly := PackedVector2Array([
			Vector2(flag10_x, bar_y + 1),
			Vector2(flag10_x - 10, bar_y + 4),
			Vector2(flag10_x, bar_y + 7)
		])
		draw_polygon(flag10_poly, [Color(0.85, 0.15, 0.22)])
		_draw_shadowed_string(Vector2(bar_x - 68, bar_y + 13), "关卡进度", 13, Color(1.0, 0.95, 0.85))

func _card_at(pos: Vector2) -> String:
	var order: Array[String] = ["heart_producer", "shooter", "wall", "bomb", "melee", "slow"]
	for i in order.size():
		var rect := Rect2(CARD_X, CARD_Y + i * (CARD_H + CARD_GAP), CARD_W, CARD_H)
		if rect.has_point(pos):
			return order[i]
	return ""

func _cell_at(pos: Vector2) -> Vector2i:
	if pos.x < float(GRID_X[0]) or pos.x > float(GRID_X[COLS]) or pos.y < float(GRID_Y[0]) or pos.y > float(GRID_Y[ROWS]):
		return Vector2i(-1, -1)
	var col := -1
	var row := -1
	for i in COLS:
		if pos.x >= float(GRID_X[i]) and pos.x <= float(GRID_X[i + 1]):
			col = i
			break
	for i in ROWS:
		if pos.y >= float(GRID_Y[i]) and pos.y <= float(GRID_Y[i + 1]):
			row = i
			break
	if col < 0 or col >= COLS or row < 0 or row >= ROWS:
		return Vector2i(-1, -1)
	return Vector2i(col, row)

func _cell_center(col: int, row: int) -> Vector2:
	return Vector2((float(GRID_X[col]) + float(GRID_X[col + 1])) * 0.5, (float(GRID_Y[row]) + float(GRID_Y[row + 1])) * 0.5)

func _cart_home_position(row: int) -> Vector2:
	return Vector2(float(GRID_X[0]) - 42.0, (float(GRID_Y[row]) + float(GRID_Y[row + 1])) * 0.5)

func _cell_size(col: int, row: int) -> Vector2:
	return Vector2(float(GRID_X[col + 1] - GRID_X[col]), float(GRID_Y[row + 1] - GRID_Y[row]))

func _col_from_x(x: float) -> int:
	for col in COLS:
		if x >= float(GRID_X[col]) and x <= float(GRID_X[col + 1]):
			return col
	if x < float(GRID_X[0]):
		return -1
	return COLS

func _draw_game_over_screen() -> void:
	var viewport_rect := Rect2(Vector2.ZERO, VIEWPORT_SIZE)
	draw_rect(viewport_rect, Color(0.12, 0.02, 0.02, 0.75))
	_draw_shadowed_string(
		Vector2(0, 220),
		"花园被黏糊占领啦！",
		42,
		Color(1.0, 0.4, 0.4),
		HORIZONTAL_ALIGNMENT_CENTER,
		VIEWPORT_SIZE.x
	)
	_draw_shadowed_string(
		Vector2(0, 280),
		"点击屏幕任意位置重新开始",
		18,
		Color(0.9, 0.8, 0.8),
		HORIZONTAL_ALIGNMENT_CENTER,
		VIEWPORT_SIZE.x
	)

func _draw_victory_screen() -> void:
	var viewport_rect := Rect2(Vector2.ZERO, VIEWPORT_SIZE)
	draw_rect(viewport_rect, Color(0.02, 0.08, 0.05, 0.75))
	_draw_shadowed_string(
		Vector2(0, 210),
		"通关成功！",
		46,
		Color(1.0, 0.84, 0.3),
		HORIZONTAL_ALIGNMENT_CENTER,
		VIEWPORT_SIZE.x
	)
	_draw_shadowed_string(
		Vector2(0, 270),
		"你成功用爱心守护了小白的花园！",
		20,
		Color(0.9, 1.0, 0.9),
		HORIZONTAL_ALIGNMENT_CENTER,
		VIEWPORT_SIZE.x
	)
	_draw_shadowed_string(
		Vector2(0, 320),
		"点击屏幕任意位置重新开始",
		16,
		Color(0.8, 0.9, 0.8),
		HORIZONTAL_ALIGNMENT_CENTER,
		VIEWPORT_SIZE.x
	)
