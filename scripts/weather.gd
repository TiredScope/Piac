extends Node

const URL: String = "https://api.brightsky.dev/current_weather"
@export var lat: float = 49.933
@export var lon: float = 11.590

#@onready var _icon_text: Label = %WetterIcon # to be replaced with something else prob.
@onready var _temp: Label = %TGrade
#@onready var _hum: Label = %HPercent # nicht
#@onready var _press: Label = %PhPa # nicht statdessen cloudcover
@onready var _wind_speed: Label = %WSpeed
@onready var _wind_dir: Label = %WDirection
@onready var _wind_arrow: TextureRect = %WArrow

var curr_data : Dictionary = {} # do we need online bool?

func _ready() -> void:
	# Create an HTTP request node and connect its completion signal.
	var time: Dictionary  = Time.get_time_dict_from_system()

	print(time) # {day:X, dst:False, hour:xx, minute:xx, month:xx, second:xx, weekday:x, year:xxxx}
	print("%02d:%02d:%02d" % [time.hour, time.minute, time.second])
	var http_request: HTTPRequest = HTTPRequest.new()
	add_child(http_request)
	http_request.request_completed.connect(self._http_request_completed) # connects nothing called yet

	# Perform a GET request. The URL below returns JSON as of writing.

	# New Stuff
	var error: Error = http_request.request(_build_url())
	if error != OK:
		push_error("An error occurred in the HTTP request.")
		print(error_string(error))

# Called when the HTTP request is completed.
func _http_request_completed(_result:int, _response_code:int, _headers:PackedStringArray, body:PackedByteArray) -> void:
	var json : JSON = JSON.new()
	json.parse(body.get_string_from_utf8())
	var response:Variant = json.get_data()

	# Will print the user agent string used by the HTTPRequest node (as recognized by httpbin.org).
	#print(response.headers["User-Agent"])
	print(JSON.stringify(response, "\t"))
	print(response["weather"]["temperature"])
	print(_build_url())
	print("body:---- ",body)
	print("bodytext:---- ",body.get_string_from_utf8())
	print("json:---- ",JSON.parse_string(body.get_string_from_utf8()))

func _build_url() -> String:
	return "%s?lat=%.4f&lon=%.4f" % [URL, lat, lon]

#func _update_weather() -> void:
	# _icon_text # to be replaced with something else prob.
#	_temp.text = str()
	#_hum
	#_press
#	_wind_speed
#	_wind_dir
#	_wind_arrow
