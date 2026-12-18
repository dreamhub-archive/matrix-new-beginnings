mob/skills/verb
	Basic_Combat()
		set category="Skills"
		usr<<"Allows you to execute basic combat moves (-Punch-Kick-Dodge-Block-)"
	Basic_Weapon()
		set category="Skills"
		usr<<"Allows you to use basic weaponary (-Hand Guns-Revolvers-)"
	Heavy_Weapon()
		set category="Skills"
		usr<<"Allows you to use heavy weaponary (-Rocket Launchers-)"
	Back_Flip()
		set category="Skills"
		usr<<"Allows you to back flip off walls by clicking on them(-Execute Back Flip-)"
	Fly()
		set category="Skills"
		if(usr.matrix==1)
			if(usr.fly==1)
				usr.icon_state="walk"
				usr.density=1
				usr.layer+=1
				usr.fly=0
				usr<<"You float to the ground"
			else
				usr.icon_state="fly"
				usr.density=0
				usr.layer=MOB_LAYER
				usr.fly=1
				usr<<"You take to the skies"
		else
			usr.icon_state="real"
			usr.density=1
			usr.fly=0
			usr.layer=MOB_LAYER
			usr<<"You cant fly here!"