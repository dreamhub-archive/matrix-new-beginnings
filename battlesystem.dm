//ATTACKS
mob/verb/Kick()
	if(usr.matrix==1)
		usr.icon_state="kick"
		for(var/mob/E in get_step(usr,usr.dir))
			var/damage=(src.Str+rand(-1,5)-E.Def)
			if(src.Speed-E.Speed+rand(-1,5)<=0)
				view()<<"<SPAN STYLE='color: white'>[E] dodges [usr]'s kick!!!</SPAN>"
			else
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[E] blocks [usr]'s kick!!!</SPAN>"
				else
					E.HP-=damage
					step_away(E,usr,2)
					density=0
					view()<<"<SPAN STYLE='color: red'>[usr] kicks [E] for [damage] damage!</SPAN>"
					view()<<sound('punch.wav')
					sleep(1)
					density=1
					if(E.HP<=0)
						if(E.player==1)
							Death(E)
							return
						else
							usr<<"<I><small>You killed the [E]!"
							if(E.player==0)
								usr.BP+=1
								usr.TBP+=1
								spar-=1
								usr<<"You gained 1 Belief Point!"
								del E
							return
		sleep(5)
		usr.icon_state="walk"
	else
		usr<<"You cant fight now!"
		return

mob/verb/Punch()
	if(usr.matrix==1)
		flick("punch",usr)
		for(var/mob/E in get_step(usr,usr.dir))
			var/damage=(src.Str+rand(-1,5)-E.Def)
			if(src.Speed-E.Speed+rand(-1,5)<=0)
				view()<<"<SPAN STYLE='color: white'>[E] dodges [usr]'s punch!!!</SPAN>"
			else
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[E] blocks [usr]'s punch!!!</SPAN>"
				else
					E.HP-=damage
					step_away(E,usr,2)
					density=0
					view()<<"<SPAN STYLE='color: red'>[usr] punches [E] for [damage] damage!</SPAN>"
					view()<<sound('punch.wav')
					sleep(1)
					density=1
					if(E.HP<=0)
						if(E.player==1)
							Death(E)
							return
						else
							usr<<"<I><small>You killed the [E]!"
							if(E.player==0)
								usr.BP+=1
								spar-=1
								usr.TBP+=1
								usr<<"You gained 1 Belief Point!"
								del E
							return
	else
		usr<<"You cant fight now!"
		return
//GUNS
mob/verb/Fire()
	if(usr.matrix==1)
		if(usr.weapon==0)
			usr<<"You dont have a weapon equiped!"
		else
			if(usr.weapon=="Hand Gun")
				if(usr.loaded>=1)
					usr.icon_state="fire"
					usr.loaded-=1
					var/obj/S=new/obj/Bullet
					view()<<sound('guncolt45.wav')
					S.loc=usr.loc
					walk(S,usr.dir,1)
					sleep(2)
					usr.icon_state="handgun"
					sleep(18)
					del S
					return
				else
					usr<<"Reload!"
			if(usr.weapon=="Revolver")
				if(usr.loaded>=1)
					usr.icon_state="fire"
					usr.loaded-=1
					var/obj/S=new/obj/Bullet
					view()<<sound('guncolt45.wav')
					S.loc=usr.loc
					walk(S,usr.dir,1)
					sleep(2)
					usr.icon_state="handgun"
					sleep(20)
					del S
					return
				else
					usr<<"Reload!"
			if(usr.weapon=="Rocket Launcher")
				if(usr.loaded>=1)
					usr.icon_state="fire"
					usr.loaded-=1
					var/obj/S=new/obj/Rocket
					view()<<sound('guncolt45.wav')
					S.loc=usr.loc
					walk(S,usr.dir,1)
					sleep(2)
					usr.icon_state="handgun"
					sleep(20)
					del S
					return
				else
					usr<<"Reload!"
	else
		usr<<"You cant fight now!"
mob/verb/Reload()
	if(usr.weapon==0)
		usr<<"You dont have a weapon equiped!"
	else
		Reloading(usr)
//AGENTS
mob
	Spar_Agent
		icon = 'agents.dmi'
		icon_state="smith"
		HP = 50
		MHP = 50
		Str = 10
		Def=10
		Speed=10
		player = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				if(src.Speed-E.Speed+rand(-1,5)<=0)
					view()<<"<SPAN STYLE='color: white'>[E] dodges [src]'s kick!!!</SPAN>"
				else
					var/damage = (src.Str+rand(-1,5)-E.Def)
					if(damage<=0)
						view()<<"<SPAN STYLE='color: blue'>[E] blocks [src]'s punch!!!</SPAN>"
					else
						E.HP -= damage
						view()<<"<SPAN STYLE='color: red'>[src] punches [E] for [damage] damage!</SPAN>"
						view()<<sound('punch.wav')
						if(E.player==1)
							if(E.HP<=0)
								Pdeath(E)