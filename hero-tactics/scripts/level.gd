extends Node

var WIDTH = 50
var HEIGHT =  50 
const CELL_SIZE = 16

@onready var tile = $TileMapLayer

func _ready() -> void:
	var grid = create_2d_array(WIDTH, HEIGHT)
	create_floor(grid)

func _process(delta: float) -> void:
	pass
	
func create_2d_array(width: int, height: int) -> Array:
	var array_2d: Array = []
	for row in range(height):            # rows
		var row_array: Array = []
		for col in range(width):         # columns
			row_array.append(0)
		array_2d.append(row_array)
	#rint(array_2d)
	return array_2d

func create_floor(grid: Array):
	for y in range(grid.size()):                # row index
		for x in range(grid[y].size()):         # column index
			grid[y][x] = randi_range(0, 1)
	print(grid)

func add_tiles(grid: Array):
	for y in range(grid.size()):                # row index
		for x in range(grid[y].size()):         # column index
			if grid[y][x] == 0:
				pass
	
