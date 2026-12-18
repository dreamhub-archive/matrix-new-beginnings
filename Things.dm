//OBJS
obj/Phone
	icon='items.dmi'
	icon_state="phone"
	density=1
	verb
		Answer()
			set src in oview(1)
			if(usr.matrix==1)
				Mexit(usr)
			else
				view()<<"[usr] picks up the phone, but nobodys there"
obj/Phone_Booth
	icon='items.dmi'
	icon_state="phonebooth"
	density=0
	layer=MOB_LAYER+10
	Enter()
		if(usr.dir==4)
			return 1
		else
			return
	verb
		Answer()
			set src in oview(0)
			if(usr.matrix==1)
				Mexit(usr)
			else
				view()<<"[usr] picks up the phone, but nobodys there"
obj/Chair
	icon='items.dmi'
	icon_state="chair"
	verb
		Plugin()
			set src in oview(0)
			switch(input("Jack In","Plug into what program?")in list("Construct","Cancel"))
				if("Matrix")
					Menter(usr)
					usr.loc=locate(38,54,1)
					new/obj/Cell_Phone(usr)
				if("Construct")
					Menter(usr)
					usr.loc=locate(45,45,4)
					new/obj/Cell_Phone(usr)
obj/Cell_Phone
	icon='items.dmi'
	icon_state="cellphone"
	verb
		Call()
			if(usr.matrix==1)
				switch(input("Operator...","Link")in list("Load a program","Need a download","Need an exit","Cancel"))
					if("Load a program")
						switch(input("What program?","Link")in list("Matrix","Armory","Jump Program","Spar Program","Cancel"))
							if("Matrix")
								usr.loc=locate(38,54,1)
							if("Armory")
								usr.loc=locate(23,84,2)
							if("Jump Program")
								usr.loc=locate(82,98,2)
							if("Spar Program")
								usr.loc=locate(91,79,2)
						return
					if("Need a download")
						switch(input("Which Download?","You have [usr.BP] Belief Points")in list("Back Flip 	 10BP","Heavy Weapons 	 50BP","Flight 	 1000BP","Cancel"))
							if("Back Flip 	 10BP")
								if(usr.BP>=10)
									usr.verbs+=/mob/skills/verb/Back_Flip
									usr.backflip=1
									usr.BP-=10
									usr<<"Download Complete"
								else
									usr<<"You dont have enough BP"
							if("Heavy Weapons 	 50BP")
								if(usr.BP>=50)
									usr.verbs+=/mob/skills/verb/Heavy_Weapon
									usr.heavyweps=1
									usr.BP-=50
									usr<<"Download Complete"
								else
									usr<<"You dont have enough BP"
							if("Flight 	 1000BP")
								if(usr.BP>=1000)
									usr.verbs+=/mob/skills/verb/Fly
									usr.flight=1
									usr.BP-=1000
									usr<<"Download Complete"
								else
									usr<<"You dont have enough BP"
						return
					if("Need an exit")
						Mexit(usr)
			else
				view()<<"[usr] tries to use the phone but finds that its gone dead"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
//Guns
obj/Hand_Gun
	icon='items.dmi'
	icon_state="handgun"
	verb
		Equip()
			if(usr.matrix==1)
				for(var/obj/hud/ammo/S in usr.client.screen)
					del(S)
				new/obj/hud/ammo/bullets/bullet(usr.client)
				if(usr.ammo>=15)
					usr.loaded=0
					usr.ammo-=15
					usr.loaded=15
					usr.maxloaded=15
				else
					usr.loaded=0
					usr.maxloaded=15
					usr.loaded=usr.ammo
					usr.ammo=0
				view()<<"[usr] pulls out their [src]"
				usr.icon_state="equiphg"
				usr.weapon=src.name
				sleep(10)
				view()<<sound('reload.wav',0,0,2)
				usr.icon_state="handgun"
				return
			else
				return
	verb
		Unequip()
			if(usr.matrix==1)
				for(var/obj/hud/ammo/S in usr.client.screen)
					del(S)
				view()<<"[usr] puts away their [src]"
				usr.icon_state="unequiphg"
				usr.weapon=0
				usr.loaded=0
				usr.maxloaded=0
				sleep(10)
				usr.icon_state="walk"
				return
			else
				return
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Revolver
	icon='items.dmi'
	icon_state="revolver"
	verb
		Equip()
			if(usr.matrix==1)
				if(usr.ammo>=6)
					usr.loaded=0
					usr.ammo-=6
					usr.loaded=6
					usr.maxloaded=6
				else
					usr.loaded=0
					usr.maxloaded=6
					usr.loaded=usr.ammo
					usr.ammo=0
				view()<<"[usr] pulls out their [src]"
				usr.icon_state="equiphg"
				usr.weapon=src.name
				sleep(10)
				view()<<sound('reload.wav',0,0,2)
				usr.icon_state="handgun"
				return
			else
				return
	verb
		Unequip()
			if(usr.matrix==1)
				view()<<"[usr] puts away their [src]"
				usr.icon_state="unequiphg"
				usr.weapon=0
				usr.loaded=0
				usr.maxloaded=0
				sleep(10)
				usr.icon_state="walk"
				return
			else
				return
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Rocket_Launcher
	icon='items.dmi'
	icon_state="rocketlauncher"
	verb
		Equip()
			if(usr.heavyweps==1)
				if(usr.matrix==1)
					if(usr.rocketammo>=1)
						usr.loaded=0
						usr.rocketammo-=1
						usr.loaded=1
						usr.maxloaded=1
					else
						usr.loaded=0
						usr.maxloaded=1
						usr.loaded=usr.rocketammo
						usr.rocketammo=0
					view()<<"[usr] pulls out their [src]"
					usr.icon_state="equiphg"
					usr.weapon=src.name
					sleep(10)
					view()<<sound('reload.wav',0,0,2)
					usr.icon_state="handgun"
					return
				else
					return
			else
				usr<<"You need a new download to use this!"
	verb
		Unequip()
			if(usr.matrix==1)
				view()<<"[usr] puts away their [src]"
				usr.icon_state="unequiphg"
				usr.weapon=0
				usr.loaded=0
				usr.maxloaded=0
				sleep(10)
				usr.icon_state="walk"
				return
			else
				return
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
//BULLETS
obj/Bullet
	icon='Guns.dmi'
	icon_state="Mini Gun Bullet"
	density=1
	Bump(mob/M)
		if(M.Speed>=100)
			src.density=0
			view(5,M) <<"[M] dodges the [src]!"
			return
		else
			var/damage=50
			M.HP-=damage
			view(5,M) <<"[M] takes [damage] damage as a [src] tears into them!"
			if(M.HP<=0)
				view(5,M) <<"The [src] has taken [M]'s last breath!"
				if(M.player==0)
					spar-=1
					del M
				else
					Death(M)
				del src
				return
			else
				del src
				return
obj/Rocket
	icon='Guns.dmi'
	icon_state="RPG Rocket./Grenade"
	density=1
	Bump(mob/M)
		if(M.Speed>=100)
			src.density=0
			view(5,M) <<"[M] dodges the [src]!"
			return
		else
			var/damage=50
			M.HP-=damage
			view(5,M) <<"[M] takes [damage] damage as a [src] explodes around them!"
			if(M.HP<=0)
				view(5,M) <<"The [src] has taken [M]'s last breath!"
				if(M.player==0)
					spar-=1
					del M
				else
					Death(M)
				del src
				return
			else
				del src
				return
//EXTRA
obj/Body
	icon='neo.dmi'
	icon_state="real"
	density=1
	verb
		Examine()
			set src in oview(1)
			usr<<"[src] is jacked into the matrix"
obj/AmmoShow
	icon='items.dmi'
	icon_state="bullet"
obj/Computer
	icon='items.dmi'
	icon_state="computer"
	density=1
obj/Seat
	icon='items.dmi'
	icon_state="seat"
	density=0
	layer=MOB_LAYER+1
mob/Morpheus_
	icon='Morpheus.dmi'
	icon_state="chair"
	Def=9999
	Speed=9999
	verb/Talk()
		set src in oview(1)
		if(usr.matrix==0)
			alert(usr,"At last, welcome [usr.name], as you no doubt have guessed, I am Morpheus","Morpheus","Its an honor to meet you")
			alert(usr,"No, the honor is mine.  I imagine that right now youre feeling a bit like Alice, tumbling down the rabbit hole? hm?","Morpheus","You could say that")
			alert(usr,"I can see it in your eyes, you have the look of a man who accepts what he sees, because he is expecting to wake up.  Ironicly this is not far from the truth, do you beleive in fate, [usr.name]?","Morpheus","No")
			alert(usr,"Why not?","Morpheus","Because I dont like the idea that im not in control of my life")
			alert(usr,"I know exactly what you mean.  Let me tell you why youre here, youre here because you know something, what you know you cant explain, but you feel it, you felt it your entire life, that theres something wrong with the world, you dont know what it is, but its there, like a splinter in your mind, driving you mad. It is this feeling that has brought you to me, do you know what im talking about?","Morpheus","The Matrix?  Do you want to know what it is?")
			alert(usr,"Yes, the Matrix is everywhere, it is all around us, even now in this very room, you can see it when you look out your window or when you turn on your television, you can feel it when you goto work, when you goto church, when you pay your taxes, it is the world that has been pulled over your eyes to blind you from the truth","Morpheus","What truth?")
			alert(usr,"That you are a slave, [usr.name], like everyone else you were born into bondage, born into a prison that you canont smell or taste or touch, a prison for your mind.  Unfortunatly no one can be told what the Matrix is, you have to see it for yourself.","Morpheus","Alright")
			switch(alert(usr,"This is your last chance, after this there is no turning back. you take the blue pill, the story ends, you wake up in your bed and beleive whatever you want to, you take the red pill you stay in wonder land and I show you just how deep the rabit hole goes.  Remember, all Im ofering is the truth nothing more.","Morpheus","Take The Red Pill","Take The Blue Pill"))
				if("Take The Red Pill")
					usr.sight=1
					usr.movable=1
					alert(usr,"Have you ever had a dream, [usr.name], that you were so sure was real? what if you were unable to wake from that dream, how would you know the difference from the dream world and the real world?","Morpheus","Wake Up")
					usr.loc=locate(10,42,3)
					usr.icon_state="reals"
					usr.dir=2
					usr.sight=0
					sleep(10)
					usr.icon_state="real"
					sleep(10)
					usr.sight=1
					usr.loc=locate(50,50,2)
					sleep(5)
					usr.movable=0
					usr.sight=0
					alert(usr,"To jack in to the matrix, get in a chair and use the plug in command.  Once inside the construct use your cell phone to continue.","Instruction","OK")
					world<<"[usr] has freed their mind!"
					usr.density=1
				if("Take The Blue Pill")
					alert(usr,"Alright, Ill give you more time then, come back when youre ready to know the truth","Morpheus","OK")
					return
		else
			alert(usr,"How do you like being a free mind, [usr.name]?","Morpheus","Its okay")
mob/Delivery_Boy
	icon='agents.dmi'
	icon_state="person"
mob/Agent_
	icon='agents.dmi'
	icon_state="smith"
mob/Cop_
	icon='agents.dmi'
	icon_state="cop"
obj/Scaffold
	icon='items.dmi'
	icon_state="scaffold"
	density=0
	layer=MOB_LAYER+1
	verb
		Go_Down()
			set src in oview(2)
			usr.movable=1
			usr.loc=locate(56,64,1)
			usr.icon_state="freeze"
			usr.dir=2
			usr.density=0
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(src,SOUTH)
			step(usr,SOUTH)
			sleep(5)
			step(usr,SOUTH)
			sleep(5)
			usr.density=1
			src.loc=locate(56,64,1)
			usr.icon_state="walk"
			usr.movable=0
obj/H
	icon='turf.dmi'
	icon_state="H"
	density=0
	layer=MOB_LAYER+1
obj/E
	icon='turf.dmi'
	icon_state="E"
	density=0
	layer=MOB_LAYER+1
obj/A
	icon='turf.dmi'
	icon_state="A"
	density=0
	layer=MOB_LAYER+1
obj/R
	icon='turf.dmi'
	icon_state="R"
	density=0
	layer=MOB_LAYER+1
obj/T
	icon='turf.dmi'
	icon_state="T"
	density=0
	layer=MOB_LAYER+1
obj/Hotel
	icon='turf.dmi'
	icon_state="hotel"
	density=0
	layer=MOB_LAYER+1
//AMMO
obj/Bullet_Box
	icon='Guns.dmi'
	icon_state="Explosive Shotgun Shell Box"
	verb
		Take_Bullets()
			set src in oview(1)
			if(usr.ammo<usr.maxammo)
				view()<<"[usr] takes some ammo"
				usr.ammo+=10
				if(usr.ammo>usr.maxammo)
					usr.ammo=usr.maxammo
				else
					return
			else
				usr<<"You cant carry anymore ammo!"
obj/Rocket_Ammo
	icon='Guns.dmi'
	icon_state="RPG Rocket./Grenade"
	verb
		Take_Rocket()
			set src in oview(1)
			if(usr.rocketammo<usr.maxrocketammo)
				view()<<"[usr] takes a rocket"
				usr.rocketammo+=1
				if(usr.rocketammo>usr.maxrocketammo)
					usr.rocketammo=usr.maxrocketammo
				else
					return
			else
				usr<<"You cant carry anymore rockets!"
//CARS
obj/Car
	icon='cars.dmi'
	icon_state="car2"
	density=1
	verb
		Drive()
			set src in oview(1)
			view()<<"[usr] gets inside the [src]"
			usr.car=src
			usr.loc=(src.loc)
			usr.icon=src.icon
			usr.icon_state=src.icon_state
			usr.verbs+=/mob/car/verb/Exit_
			usr.car=src.icon_state
			usr.matrixtemp=usr.matrix
			usr.matrix=0
			del src
mob/car/verb/Exit_()
	var/obj/C=new/obj/Car
	C.loc=usr.loc
	C.icon_state=usr.car
	usr.icon='Neo.dmi'
	usr.icon_state="walk"
	usr.loc=locate(usr.x-1,usr.y,usr.z)
	usr.car=0
	usr.matrix=usr.matrixtemp
	usr.verbs-=/mob/car/verb/Exit_
//RANDOM
obj/Trash_Can
	icon='items.dmi'
	icon_state="trashcan"
	density=1
obj/Matrix_View_Screen
	icon='items.dmi'
	icon_state="screen"
	density=1
	layer=MOB_LAYER+10
obj/Matrix_View_Screen_
	icon='items.dmi'
	icon_state="screenl"
	density=1
	layer=MOB_LAYER+10
obj/Matrix_View_Screen__
	icon='items.dmi'
	icon_state="screenr"
	density=1
	layer=MOB_LAYER+10
obj/Pipe
	icon='items.dmi'
	icon_state="bar"
	density=0
	layer=MOB_LAYER+10
obj/Pipe_
	icon='items.dmi'
	icon_state="bar1"
	density=0
	layer=MOB_LAYER+10
obj/Operator
	icon='items.dmi'
	icon_state="operator"
	density=1
obj/Pilot
	icon='items.dmi'
	icon_state="pilot"
	density=1
obj/Holographics
	icon='items.dmi'
	icon_state="hologram"
	density=1
