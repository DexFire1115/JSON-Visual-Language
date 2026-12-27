extends Label
class_name BlockLabel
const scene_path : String = "res://Blocks/BlockLabel.tscn"

@export var textdata := ""

static func create_text(inputText: String) -> BlockLabel:
	var node: BlockLabel = preload(scene_path).instantiate()
	node.textdata = inputText
	return node

func _ready() -> void:
	text = textdata
