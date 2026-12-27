extends Node

@export var blockSet: Dictionary[String, Statement] = {}

@onready var blocksdata: Dictionary = JSON.parse_string(
	FileAccess.get_file_as_string("res://blocks.json"))

func addBlock(block: Statement):
	blockSet.set(String.num_int64(blockSet.size(), 16), block)

func getBlock(blockName: String):
	return blockSet.get(blockName)
