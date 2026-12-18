client
	command_prompt = "The Matrix"
	script = "<STYLE>BODY {background: black; color: green}</STYLE>"
	base_num_characters_allowed = 3

world
	name = "The Matrix: Overloaded"
	status = "Are You The One?"
	hub = "Strai.TheMatrixOverloaded "
	mob=/mob/create_character
	turf=/turf/construct

mob/create_character
	var/mob/character
	Login()
		alert(usr,"No HTML or numbers in your name","Keep It Simple")
		var/charactername = input("What is your name?","Character Name",usr.key)
		switch(input("Choose Your Appearance","Character Appearance (More Soon To Come)")in list("Neo    (Male)","Trinity (Female)"))
			if("Neo    (Male)")
				character = new /mob/You/Neo()
			if("Trinity (Female)")
				character = new /mob/You/Trinity()
		character.name = charactername
		src.client.mob = character
		character.player=1
		character<<"Welcome to the Matrix"
		character<<"We are currently alpha testing."
		world<<"<B><I>[character] has logged in!"
		character.body="None Yet"
		character.verbs+=/mob/skills/verb/Basic_Combat
		character.verbs+=/mob/skills/verb/Basic_Weapon
		character.movable=1
		character.dir=1
		character.loc=locate(84,20,3)
		var/mob/S=new/mob/Delivery_Boy
		var/mob/X=new/mob/Delivery_Boy
		X.loc=locate(94,17,3)
		S.loc=locate(90,17,3)
		S.car=1
		S.density=0
		step(S,WEST)
		sleep(5)
		step(S,WEST)
		sleep(5)
		step(S,WEST)
		sleep(5)
		step(S,WEST)
		sleep(5)
		step(S,WEST)
		sleep(5)
		step(S,NORTH)
		sleep(5)
		step(S,NORTH)
		sleep(5)
		step(S,NORTH)
		sleep(5)
		S.dir=8
		sleep(5)
		alert(character,"Are you [character.name]?","Delivery Boy","Yes")
		sleep(5)
		character<<"The delivery boy hands you a package"
		alert(character,"This is for you","Delivery Boy","Thanks")
		step(S,SOUTH)
		sleep(5)
		step(S,SOUTH)
		sleep(5)
		character<<"You open the package and find a cell phone inside"
		step(S,SOUTH)
		sleep(5)
		character<<sound('phone.wav')
		walk_to(S,X,0,5)
		sleep(5)
		character<<"You pickup the phone"
		sleep(5)
		alert(character,"","","Hello?")
		alert(character,"Hello [character.name], do you know who this is?","Voice On Phone","Morpheus?")
		alert(character,"Yes, I've been looking for you [character.name].  I dont know if your ready for what I want to show you, but unfortunately you and i have run out of time.  There coming for you [character.name] and I dont know what theyre going to do...","Morpheus","Whose coming for me?")
		alert(character,"Stand up and see for yourself","Morpheus","What? Right now?")
		alert(character,"Yes, now, and do it slowly","Morpheus","Look")
		step(character,EAST)
		sleep(5)
		character.dir=2
		sleep(2)
		character.icon_state="invis"
		character.loc=locate(84,11,3)
		sleep(10)
		character.icon_state="walk"
		character.loc=locate(85,20,3)
		alert(character,"","","What do they want from me?")
		alert(character,"I dont know, but if you dont want to find out I suggest you get out of there.","Morpheus","How?")
		alert(character,"I can guide you but you must do exactly as I say","Morpheus","OK")
		alert(character,"When I tell you, goto the end of the row to the office at the end of the hall, stay as low as u can... Go now","Morpheus","OK")
		alert(character,"Use the arrow keys to move","Instructions","OK")
		character.movable=0
		character.currenticon=character.icon
		character.currenticon_state=character.icon_state
		character.jackx=50
		character.jacky=50
		character.jackz=2
		character.body=S
		del X
		return
mob/You/Logout()
	world<<"<B><I>[usr] has logged out!"
	del usr.body
	sleep(1)
	del usr
var/const/manual = {"
<html>
<head><title>Game Manual</title></head><body>
<body bgcolor="black" text="00CC00">
<center><B><H1>The Matrix: Overloaded</H1></B><p>
<H3>Welcome to <I><U><B>The Matrix: Overloaded</I></U></B><br>
<p>
Object Interaction:<br>
~Use the left and right mouse buttons to interact with objects<P>
The Construct:<br>
~This is where you can load all the programs from<br>
~Once inside use your cell phone to tell the operator what you need<p>
</body></html>"}

mob/You/Neo
	icon='Neo.dmi'
	icon_state="walk"
mob/You/Old
	icon='old.dmi'
	icon_state="walk"
mob/You/Trinity
	icon='Trinity.dmi'
	icon_state="walk"

//VARIABLES
mob/var/HP=100
mob/var/MHP=100
mob/var/BP=0
mob/var/TBP=0
mob/var/Str=10
mob/var/Def=10
mob/var/Speed=10
mob/var/weapon=0
mob/var/matrix=0
mob/var/body=0
mob/var/jackx=0
mob/var/jacky=0
mob/var/jackz=0
mob/var/mute=0
mob/var/player=0
mob/var/flip=0
mob/var/currenticon=0
mob/var/currenticon_state=0
mob/var/jump=0
mob/var/car=0
mob/var/movable=0
mob/var/fly=0
mob/var/matrixtemp=0
area/var/car=0
turf/var/car=0
obj/var/car=0
obj/var/lastx=0
obj/var/lasty=0
obj/var/lastz=0
var/spar=0
//ammo
mob/var/reloading=0
mob/var/ammo=0
mob/var/maxammo=50
mob/var/rocketammo=0
mob/var/maxrocketammo=5
mob/var/loaded=0
mob/var/maxloaded=0
//skills
mob/var/heavyweps=0
mob/var/backflip=0
mob/var/flight=0

//TURF
turf
	layer=TURF_LAYER
	icon='turf.dmi'
	grass
		icon_state="grass"
		density=0
	road
		icon_state="road"
		density=0
	roadl
		icon_state="roadl"
		density=0
	roadr
		icon_state="roadr"
		density=0
	roadm
		icon_state="roadm"
		density=0
	roadt
		icon_state="roadt"
		density=0
	roadb
		icon_state="roadb"
		density=0
	roadh
		icon_state="roadh"
		density=0
	stairs
		icon_state="stairs"
		density=0
	brown
		icon_state="brown"
		density=0
	sidewalk
		icon_state="concrete"
		density=0
	road
		icon_state="road"
		density=0
	pod
		icon_state="pod"
		density=0
		layer=MOB_LAYER+1
	construct
		icon_state="construct"
		density=0
	floor
		icon_state="floor"
		density=0
	floor_
		icon_state="floorw"
		density=0
	floor__
		icon_state="floor1"
		density=0
	floor___
		icon_state="floor2"
		density=0
	construct
		icon_state="construct"
		density=0
	constructend
		icon_state="constructend"
		density=1
	black
		icon_state="black"
		density=1
	Mount
		icon_state="mount"
		density=1
	Mount_Seat
		icon_state="mountseat"
		density=1
		verb
			Mount()
				set src in oview(1)
				src.density=0
				usr.loc=locate(src.x,src.y,src.z)
				usr.movable=1
				usr.icon_state="mount"
		verb
			DisMount()
				set src in oview(0)
				usr.icon_state="real"
				usr.movable=0
				usr.density=1
				usr.loc=locate(usr.x,usr.y-1,usr.z)
	black
		icon_state="black"
		density=1
	nwallr
		icon_state="nwr"
		density=1
	nwalll
		icon_state="nwl"
		density=1
	nwallt
		icon_state="nwt"
		density=1
	nwallb
		icon_state="nwb"
		density=1
	nwallw
		icon_state="nww"
		density=1
	nwallwr
		icon_state="nwwr"
		density=1
	nwallwl
		icon_state="nwwl"
		density=1
	seperator
		icon_state="seperator"
		density=1
	fence
		icon_state="fence"
		density=0
		layer=MOB_LAYER+10
		Enter()
			if(usr.dir==1)
				return
			else
				return 1
		Exit()
			if(usr.dir==2)
				return
			else
				return 1
	fence_
		icon_state="fencet"
		density=0
		layer=MOB_LAYER+10
	fence__
		icon_state="fencetr"
		density=1
	fence___
		icon_state="fencetl"
		density=1
	Street_Sign
		icon_state="street"
		density=0
		layer=MOB_LAYER+10
	Hover_Pad
		icon_state="pad"
		density=1
	Ladder
		icon_state="ladder"
		density=1
		Click()
			usr.loc=locate(50,54,5)
			return
	Hatch
		icon_state="hatch"
		density=1
		Click()
			usr.loc=locate(50,53,2)
			return
	glass
		icon_state="window"
		density=1
		Click()
			if(usr.backflip==1)
				usr.flip=1
				usr.density=0
				usr.layer+=10
				sleep(5)
				step_away(usr,src,1)
				usr.icon_state="flip"
				sleep(10)
				usr.flip=0
				usr.density=1
				usr.layer-=10
				usr.icon_state="walk"
	wall
		icon_state="wall"
		density=1
		Click()
			if(usr.backflip==1)
				usr.flip=1
				usr.density=0
				usr.layer+=10
				sleep(5)
				step_away(usr,src,1)
				usr.icon_state="flip"
				sleep(10)
				usr.flip=0
				usr.density=1
				usr.layer-=10
				usr.icon_state="walk"
	wall_
		icon_state="walltop"
		density=1

	brick
		icon_state="brick"
		density=1
		Click()
			if(usr.backflip==1)
				usr.flip=1
				usr.density=0
				usr.layer+=10
				sleep(5)
				step_away(usr,src,1)
				usr.icon_state="flip"
				sleep(10)
				usr.flip=0
				usr.density=1
				usr.layer-=10
				usr.icon_state="walk"
	brick_
		icon_state="bricktop"
		density=1
	To_The_Matrix
		icon_state="matrixdoor"
		density=0
		layer=MOB_LAYER+2
		Entered()
			sleep(5)
			usr.matrix=1
			usr.loc=locate(38,54,1)
	Post
		icon_state="post"
		density=0
		layer=MOB_LAYER+2
		Enter()
			if(usr.dir==1)
				return
			else
				return 1
		Exit()
			if(usr.dir==2)
				return
			else
				return 1
	Pizza
		icon_state="pizza"
		density=0
		layer=MOB_LAYER+2
	Locked_Door
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				usr<<"This door is locked"
	Locked_Door_
		icon_state="door1"
		density=1
		verb
			Open()
				set src in oview(1)
				usr<<"This door is locked"
	Glass_Door
		icon_state="windowdoor"
		density=1
		verb
			Open()
				set src in oview(1)
				src.dir=6
				sleep(1)
				src.dir=1
				sleep(1)
				src.dir=10
				sleep(1)
				src.dir=4
				sleep(1)
				src.dir=5
				sleep(1)
				src.dir=8
				sleep(1)
				src.dir=9
				sleep(1)
				src.density=0
			Close()
				set src in oview(1)
				src.dir=8
				sleep(1)
				src.dir=5
				sleep(1)
				src.dir=4
				sleep(1)
				src.dir=10
				sleep(1)
				src.dir=1
				sleep(1)
				src.dir=6
				sleep(1)
				src.dir=2
				sleep(1)
				src.density=1
	Door
		icon_state="door"
		density=1
		verb
			Open()
				set src in oview(1)
				src.dir=2
				sleep(2)
				src.dir=4
				sleep(2)
				src.dir=8
				sleep(2)
				src.density=0
			Close()
				set src in oview(1)
				src.dir=8
				sleep(2)
				src.dir=4
				sleep(2)
				src.dir=2
				sleep(2)
				src.density=1
	Door_
		icon_state="door1"
		density=1
		verb
			Open()
				set src in oview(1)
				src.dir=2
				sleep(2)
				src.dir=4
				sleep(2)
				src.dir=8
				sleep(2)
				src.density=0
			Close()
				set src in oview(1)
				src.dir=8
				sleep(2)
				src.dir=4
				sleep(2)
				src.dir=2
				sleep(2)
				src.density=1
	Hand_Guns
		icon_state="gunrack"
		density=1
		verb
			Take()
				set src in oview(1)
				new/obj/Hand_Gun(usr)
				view()<<"[usr] takes a hand gun"
	Revolvers
		icon_state="revrack"
		density=1
		verb
			Take()
				set src in oview(1)
				new/obj/Revolver(usr)
				view()<<"[usr] takes a revolver"
	Rocket_Launchers
		icon_state="rocketrack"
		density=1
		verb
			Take()
				set src in oview(1)
				new/obj/Rocket_Launcher(usr)
				view()<<"[usr] takes a Rocket Launcher"
	roof
		icon_state="roof"
		density=0
	roofl
		icon_state="roofl"
		density=1
	roofr
		icon_state="roofr"
		density=1
	rooft
		icon_state="rooft"
		density=1
	roofb
		icon_state="roofb"
		density=1
	roofrt
		icon_state="roofrt"
		density=1
	rooflt
		icon_state="rooflt"
		density=1
	rooflb
		icon_state="rooflb"
		density=1
	roofrb
		icon_state="roofrb"
		density=1
	stairwell
		icon_state="stairwell"
		density=0
		layer=MOB_LAYER+10
		Entered()
			usr.loc=locate(38,54,1)
	Elevator
		icon_state="elevatordoors"
		density=1
		verb
			Open()
				set src in oview(1)
				src.dir=6
				sleep(1)
				src.dir=1
				sleep(1)
				src.dir=10
				sleep(1)
				src.dir=4
				sleep(1)
				src.dir=5
				sleep(1)
				src.dir=8
				sleep(1)
				src.dir=9
				sleep(1)
				src.density=0
			Close()
				set src in oview(1)
				src.dir=8
				sleep(1)
				src.dir=5
				sleep(1)
				src.dir=4
				sleep(1)
				src.dir=10
				sleep(1)
				src.dir=1
				sleep(1)
				src.dir=6
				sleep(1)
				src.dir=2
				sleep(1)
				src.density=1
	frame
		icon_state="frame"
		density=0
		layer=MOB_LAYER+10
	desk
		icon_state="desk"
		density=1
	desk_
		icon_state="deskl"
		density=1
	desk__
		icon_state="deskr"
		density=1
	desk___
		icon_state="deskul"
		density=1
	desk____
		icon_state="deskur"
		density=1
	table
		icon_state="table"
		density=1
	table_
		icon_state="table1"
		density=1
	chair
		icon_state="chair"
		density=0
	jump
		icon_state="construct"
		layer=TURF_LAYER-1
		density=1
		verb
			Jump()
				set src in oview(1)
				if(usr.jump==0)
					usr.jump=1
					if(usr.BP>=10)
						usr.TBP+=1
						usr.BP+=1
						view()<<"[usr] attempts the jump"
						view()<<"[usr] made the jump!"
						usr.loc=locate(94,98,2)
						sleep(50)
						usr.jump=0
					else
						usr.TBP+=2
						usr.BP+=2
						view()<<"[usr] attempts the jump"
						view()<<"[usr] plumets off the roof!"
						Pdeath(usr)
						sleep(50)
						usr.jump=0
				else
					usr<<"You cant jump again yet!"
					return
	spar
		layer=TURF_LAYER-1
		density=0
		verb
			Spar()
				set src in oview(0)
				if(spar<2)
					new/mob/Spar_Agent(usr.loc)
					spar+=1
				else
					usr<<"Cannot create anymore spar agents!"

	PB_grass
		icon_state="grass"
		density=0
		Enter()
			if(usr.dir==4)
				return 1
			else
				return
		Exit()
			if(usr.dir==8)
				return 1
			else
				return
//AREAS
area/block
	icon='turf.dmi'
	icon_state="construct"
	layer=TURF_LAYER-1
	density=1
area/wrongway
	icon='turf.dmi'
	icon_state="construc"
	layer=TURF_LAYER-1
	density=1
	Enter()
		if(usr.car==0)
			alert(usr,"Where are you going?","Voice on phone","Oops")
			return
		else
			return 1
area/doornote
	icon='turf.dmi'
	icon_state="construc"
	layer=TURF_LAYER-1
	density=0
	Entered()
		alert(usr,"To open doors right click on them and select the open command","Instructions","OK")
//VERBS
mob/verb/Msg_All(t as text)
	if(usr.mute==0)
		world<<"<SPAN STYLE='color: white'>World message from [usr]<SPAN STYLE='color: white'>: [t]</SPAN>"
	else
		usr<<"You cant send messages when your muted!"
mob/verb/Say(t as text)
	if(usr.mute==0)
		view()<<"<SPAN STYLE='color: aqua'>[usr] says<SPAN STYLE='color: aqua'>: [t]</SPAN>"
	else
		usr<<"You cant send messages when your muted!"
mob/verb/Who()
	var/mob/M
	var/online=0
	for(M in world)
		if(M.key)
			online+=1
	usr << "[online] Players Online:"
	for(M in world)
		if(M.key)
			usr << "<B><SPAN STYLE='color: green'>Name- [M.name]	Key- [M.key]	Belief- [M.TBP]</SPAN></B>"

mob/verb/Options()
	switch(input("What would you like to change?","Options")in list("Music","Cancel"))
		if("Music")
			switch(input("Change Track","Music")in list("Bad Blood","Dragula","Duhast","Matrix","Rock is Dead","Shove It","~Shove It~","Spy Break","The Matrix","Wake Up","None","Cancel"))
				if("Bad Blood")
					usr<<sound('badblood.mid',1,0,1)
				if("Dragula")
					usr<<sound('dragula.mid',1,0,1)
				if("Duhast")
					usr<<sound('duhast.mid',1,0,1)
				if("Matrix")
					usr<<sound('matrix.mid',1,0,1)
				if("Rock is Dead")
					usr<<sound('rockisdead.mid',1,0,1)
				if("Shove It")
					usr<<sound('shoveit.mid',1,0,1)
				if("~Shove It~")
					usr<<sound('shovit2.mid',1,0,1)
				if("Spy Break")
					usr<<sound('spybreak.mid',1,0,1)
				if("The Matrix")
					usr<<sound('the_matrix.mid',1,0,1)
				if("Wake Up")
					usr<<sound('wakeup.mid',1,0,1)
				if("None")
					usr<<sound('endmusic.mid',0,0,1)
mob/Stat()
	statpanel("Inventory")
	stat(src.contents)
	statpanel("Stats")
	stat("Name:",src.name)
	stat("Health:","[src.HP]/[src.MHP]")
	stat("Belief:","[src.BP]/[src.TBP]")
	stat("Strength:","[src.Str]")
	stat("Defense:","[src.Def]")
	stat("Speed:","[src.Speed]")
	stat("Weapon:","[src.weapon]")
	stat("Loaded:","[src.loaded]/[src.maxloaded]")
	stat("Ammo:","[src.ammo]/[src.maxammo]")
	stat("Rocket:","[src.rocketammo]/[src.maxrocketammo]")

proc/Death(mob/E in world)
	if(E.HP<=0)
		if(E.matrix==1)
			if(E.car==1)
				var/obj/C=new/obj/Car
				C.loc=E.loc
				C.icon_state=E.car
				E.car=0
				E.verbs-=/mob/car/verb/Exit_
			for(var/obj/O in E.contents)
				O.loc=E.loc
			E<<"<I><small>You died!"
			world<<"<SPAN STYLE='color: red'><B>[E] has been killed...</SPAN>"
			E.matrix=0
			E.icon=E.currenticon
			E.icon_state=E.currenticon_state
			del E.body
			E.loc=locate(50,50,2)
			E.verbs-=/mob/car/verb/Exit_
			for(var/obj/hud/ammo/S in E.client.screen)
				del(S)
			E.HP=E.MHP
		else
			world<<"<SPAN STYLE='color: red'><B>[E] has been killed...</SPAN>"
			E.loc=locate(84,20,3)
			usr.icon_state="walk"
			E.HP=E.MHP
proc/Pdeath(mob/E in world)
	if(E.car==1)
		var/obj/C=new/obj/Car
		C.loc=E.loc
		C.icon_state=E.car
		E.car=0
		E.verbs-=/mob/car/verb/Exit_
	E.contents.Cut()
	E.matrix=0
	E.icon=E.currenticon
	E.icon_state=E.currenticon_state
	E.verbs-=/mob/car/verb/Exit_
	del E.body
	E.loc=locate(E.jackx,E.jacky,E.jackz)
	view()<<"The operator unplugs [E]"
	for(var/obj/hud/ammo/S in E.client.screen)
		del(S)
	E.HP=E.MHP