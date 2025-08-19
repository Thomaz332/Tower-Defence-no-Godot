extends StaticBody2D

var Bullet = preload("res://RedBullet.tscn")
var BulletDamage = 5
var pathName
var CurrTargets = []
var curr

func _on_tower_body_entered(body):
	if "Enemie A" in body.name:
		var tempArray = []
		CurrTargets = get_node("Tower").get_overlapping_bodies()
	
		for i in CurrTargets:
			if "Enemie" in i.name:
				tempArray.append(i)
		var CurrTarget = null
		
		for i in tempArray:
			if CurrTarget == null:
				CurrTarget = i.get_node("../")
			else:			
				if i.get_parent().get_progress() > CurrTarget.get_progress():
					CurrTarget = i.get_node("../")
		
		curr = CurrTarget
		pathName = CurrTarget.get_parent().name
		var tempBullet = Bullet.instantiate()
		tempBullet.pathName = pathName
		tempBullet.bulletDamage = BulletDamage
		get_node("BulletContainer").add_child(tempBullet)
		tempBullet.global_position = $Aim.global_position

func _on_tower_body_exited(body) :
	pass # Replace with function body.
