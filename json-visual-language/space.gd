extends Control

func _ready() -> void:
	add_child(Statement.create_statement("statement"))
	add_child(Statement.create_statement("reporter"))
	add_child(Statement.create_statement("input"))
	add_child(Statement.create_statement("hat"))
	add_child(Statement.create_statement("statement", "hello world"))
	add_child(Statement.create_statement("statement", "this has a parameter $s"))
	add_child(Statement.create_statement("statement", "$s $s $s $s hi $s"))
	add_child(Statement.create_statement("statement", "$s $s $n $s hi $s"))
	add_child(Statement.create_statement("statement", "addLog $s"))
	var i := 1
	for c in get_children():
		c.position = Vector2(75, i * 75)
		i += 1
	print(Global.blockSet)
