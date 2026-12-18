proc
	Reloading()
		usr.reloading=0
		if(usr.weapon=="Hand Gun")
			if(usr.ammo>=1)
				if(usr.loaded<usr.maxloaded)
					usr.ammo-=1
					usr.loaded+=1
					view()<<sound('reload.wav',0,0,2)
					if(usr.loaded==usr.maxloaded)
						usr<<"Reloaded!"
						usr.reloading=1
				else
					usr<<"You dont need to reload!"
					usr.reloading=1
			else
				usr<<"Your out of ammo!"
				usr.reloading=1
				return
			if(usr.reloading==0)
				Reloading(usr)
			else
				return
		if(usr.weapon=="Revolver")
			if(usr.ammo>=1)
				if(usr.loaded<usr.maxloaded)
					usr.ammo-=1
					usr.loaded+=1
					view()<<sound('reload.wav',0,1,2)
					if(usr.loaded==usr.maxloaded)
						usr<<"Reloaded!"
						usr.reloading=1
				else
					usr<<"You dont need to reload!"
					usr.reloading=1
			else
				usr<<"Your out of ammo!"
				usr.reloading=1
				return
			if(usr.reloading==0)
				Reloading(usr)
			else
				return
		if(usr.weapon=="Rocket Launcher")
			if(usr.rocketammo>=1)
				if(usr.loaded<usr.maxloaded)
					usr.rocketammo-=1
					usr.loaded+=1
					view()<<sound('reload.wav',0,0,2)
					if(usr.loaded==usr.maxloaded)
						usr<<"Reloaded!"
						usr.reloading=1
				else
					usr<<"You dont need to reload!"
					usr.reloading=1
			else
				usr<<"Your out of rockets!"
				usr.reloading=1
				return
			if(usr.reloading==0)
				Reloading(usr)
			else
				return
	Mexit()
		if(usr.matrix==1)
			if(usr.car==1)
				var/obj/C=new/obj/Car
				C.loc=usr.loc
				C.icon_state=usr.car
				usr.car=0
				usr.verbs-=/mob/car/verb/Exit_
			usr.icon=usr.currenticon
			usr.icon_state="matrix"
			view()<<sound('phone.wav')
			view()<<"[usr] picks up the phone"
			sleep(10)
			usr.dir=2
			usr.loc=locate(usr.jackx,usr.jacky,usr.jackz)
			usr.icon=usr.currenticon
			usr.icon_state=usr.currenticon_state
			for(var/obj/hud/ammo/S in usr.client.screen)
				del(S)
			del usr.body
			usr.contents.Cut()
			usr.HP=usr.MHP
			usr.ammo=0
			usr.loaded=0
			usr.maxloaded=0
			usr.matrix=0
			usr.weapon=0
			view()<<"[usr] unplugs from the matrix"
			usr.verbs-=/mob/car/verb/Exit_
		else
			usr<<"You arent in the matrix"
	Menter()
		usr.dir=2
		view()<<"[usr] jacks into the matrix"
		usr.icon_state="reals"
		sleep(5)
		usr.sight=1
		usr.jackx=usr.x
		usr.jacky=usr.y
		usr.jackz=usr.z
		usr.HP=usr.MHP
		usr.currenticon=usr.icon
		usr.currenticon_state="real"
		usr.matrix=1
		usr.contents.Cut()
		usr.weapon=0
		for(var/obj/hud/ammo/S in usr.client.screen)
			del(S)
		var/obj/S=new/obj/Body
		S.loc=usr.loc
		S.name=usr.name
		S.icon=usr.currenticon
		S.icon_state="reals"
		usr.body=S
		usr.icon_state="walk"
		sleep(2)
		usr.sight=0
//ScreenShows
obj
	hud
		ammo
			layer = MOB_LAYER + 1
			bullets
				icon = 'items.dmi'
				bullet
					icon_state = "bullet"
					Click()
						usr<<"How much ammo you have left in your gun"
					New(client/C)
						screen_loc = "1,1"
						C.screen+=src
client.Move()
	if(mob.movable==0)
		return..()
	else
		return