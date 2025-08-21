extends Node


var _event:Dictionary


func _subscriber(event_name:String,subscriber:Object,method:String)->void:
	if not _event.has(event_name):
		_event[event_name]=[]
		
		
	for connection in _event[event_name]:
		if connection["subscriber"]==subscriber and connection["method"]==method:
			return
	
	_event[event_name].append({"subscriber":subscriber,"method":method})
	
	
func _publish(event_name:String,data:Dictionary)->void:
	if not event_name in _event:
		return
		
	for connection in _event[event_name]:
		if is_instance_valid(connection["subscriber"]):
			connection["subscriber"].call_deferred(connection["method"],data)
		else:
			_event[event_name].erase(connection)
	

func _unsubscribe(event_name:String,subscriber:Object,method:String)->void:
	_event[event_name].filter(
		func(connection):
			return connection["subscriber"]==subscriber and connection["method"]==method
	)
	
