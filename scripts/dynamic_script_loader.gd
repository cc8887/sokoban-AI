extends Node

class_name DynamicScriptLoader

var loaded_scripts: Dictionary = {}

func load_script(script_path: String, script_name: String = "") -> bool:
	if not FileAccess.file_exists(script_path):
		push_error("脚本文件不存在: " + script_path)
		return false
	
	var script = load(script_path)
	if script == null:
		push_error("无法加载脚本: " + script_path)
		return false
	
	var name_key = script_name if script_name != "" else script_path
	
	if loaded_scripts.has(name_key):
		push_warning("脚本已加载，将覆盖: " + name_key)
		unload_script(name_key)
	
	var script_instance = script.new()
	loaded_scripts[name_key] = {
		"script": script,
		"instance": script_instance,
		"path": script_path
	}
	
	print("成功加载脚本: " + name_key)
	return true

func load_scripts_from_directory(directory_path: String, pattern: String = "*.gd") -> int:
	var loaded_count = 0
	var dir = DirAccess.open(directory_path)
	
	if dir == null:
		push_error("无法打开目录: " + directory_path)
		return 0
	
	dir.list_dir_begin()
	var file_name = dir.get_next()
	
	while file_name != "":
		if not dir.current_is_dir() and file_name.match(pattern):
			var full_path = directory_path.path_join(file_name)
			var script_name = file_name.get_basename()
			if load_script(full_path, script_name):
				loaded_count += 1
		file_name = dir.get_next()
	
	dir.list_dir_end()
	print("从目录 %s 加载了 %d 个脚本" % [directory_path, loaded_count])
	return loaded_count

func unload_script(script_name: String) -> bool:
	if not loaded_scripts.has(script_name):
		push_warning("脚本未加载: " + script_name)
		return false
	
	var script_data = loaded_scripts[script_name]
	if script_data.instance != null:
		if script_data.instance.has_method("_cleanup"):
			script_data.instance._cleanup()
		script_data.instance.free()
	
	loaded_scripts.erase(script_name)
	print("成功卸载脚本: " + script_name)
	return true

func unload_all_scripts() -> void:
	var script_names = loaded_scripts.keys()
	for script_name in script_names:
		unload_script(script_name)
	print("已卸载所有脚本")

func call_function(script_name: String, function_name: String, args: Array = []) -> Variant:
	if not loaded_scripts.has(script_name):
		push_error("脚本未加载: " + script_name)
		return null
	
	var script_instance = loaded_scripts[script_name].instance
	
	if not script_instance.has_method(function_name):
		push_error("脚本 %s 中不存在函数: %s" % [script_name, function_name])
		return null
	
	return script_instance.callv(function_name, args)

func has_script(script_name: String) -> bool:
	return loaded_scripts.has(script_name)

func has_function(script_name: String, function_name: String) -> bool:
	if not loaded_scripts.has(script_name):
		return false
	return loaded_scripts[script_name].instance.has_method(function_name)

func get_loaded_scripts() -> Array:
	return loaded_scripts.keys()

func get_script_info(script_name: String) -> Dictionary:
	if not loaded_scripts.has(script_name):
		return {}
	
	var script_data = loaded_scripts[script_name]
	var methods = []
	
	var script_instance = script_data.instance
	for method in script_instance.get_method_list():
		if not method.name.begins_with("_") or method.name == "_init":
			methods.append(method.name)
	
	return {
		"name": script_name,
		"path": script_data.path,
		"methods": methods
	}

func reload_script(script_name: String) -> bool:
	if not loaded_scripts.has(script_name):
		push_error("脚本未加载，无法重载: " + script_name)
		return false
	
	var script_path = loaded_scripts[script_name].path
	unload_script(script_name)
	return load_script(script_path, script_name)
