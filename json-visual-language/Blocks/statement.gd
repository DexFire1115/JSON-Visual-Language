extends PanelContainer
class_name Statement
const scene_path : String = "res://Blocks/Statement.tscn"

@export var type: String
@export var style: String
@export var data: Dictionary
@export var texture: DPITexture
@export var parent: String
@export var child: String


@onready var block := $Block
@onready var content := $Contents
@onready var lMargin := $Contents/LeftMargin
@onready var tMargin := $Contents/Rows/TopMargin
@onready var rMargin := $Contents/RightMargin
@onready var bMargin := $Contents/Rows/BottomMargin
@onready var rows := $Contents/Rows
@onready var currentRow := $Contents/Rows/Elements

static func create_statement(blockType: String, styleStr := "") -> Statement:
	if(!Global.blocksdata.has(blockType)): return null
	var node: Statement = preload(scene_path).instantiate()
	node.type = blockType
	node.style = styleStr
	node.data = Global.blocksdata[blockType]
	node.texture = DPITexture.create_from_string(FileAccess.get_file_as_string(node.data["file"]))
	Global.addBlock(node)
	return node

func _ready() -> void:
	block.texture = texture
	block.region_rect = Rect2(Vector2(0,0), texture.get_size())
	setAllMargins()
	parseStyle(style)

func parseStyle(s: String):
	var arr := s.split("$n")
	for i in range(arr.size()):
		parseInputs(arr[i])
		if(i == arr.size() - 1): continue
		var newRow := HBoxContainer.new()
		currentRow.add_sibling(newRow)
		currentRow = newRow

func parseInputs(s: String):
	var arr := s.split("$s")
	for i in range(arr.size()):
		parseAddContent(arr[i])
		if(i == arr.size() - 1): continue
		currentRow.add_child(Statement.create_statement("input", "*10"))

func parseAddContent(s: String):
	if(s.begins_with("*")):
		currentRow.add_child(Statement.create_statement("reporter", s.replace("*", "")))
	else:
		currentRow.add_child(BlockLabel.create_text(s))

func setAllMargins():
	block.patch_margin_left = data["patch_margins"]["left"]
	block.patch_margin_top = data["patch_margins"]["top"]
	block.patch_margin_right = data["patch_margins"]["right"]
	block.patch_margin_bottom = data["patch_margins"]["bottom"]
	setContentsMargin(lMargin, "left", true)
	setContentsMargin(tMargin, "top", false)
	setContentsMargin(rMargin, "right", true)
	setContentsMargin(bMargin, "bottom", false)

func setContentsMargin(object: Node, direction: String, xy: bool):
	var amt = data["contents_margins"][direction]
	object.custom_minimum_size = Vector2(amt, 0) if (xy) else Vector2(0, amt)
	object.custom_maximum_size = object.custom_minimum_size
