x_speed = 0; //reset horizontal speed 
y_speed = 0;//Add gravity to y_speed 

if keyboard_check(vk_right){//if the right arrow key is pressed 
	x_speed = movement_speed;//set the horizontal speed to whale's movement_speed
}else if keyboard_check(vk_left){//otherwise,if the left arrow key is pressed
	x_speed = -movement_speed;//set the horizontal speed to negative whale's movement_speed,making her move left 
}else if keyboard_check(vk_up){//the up arrow key is pressed
	y_speed = -movement_speed;//set the vertical speed to negative whale's movement_speed
}else if keyboard_check(vk_down){//the down arrow key is pressed
	y_speed = movement_speed;//set the vertical speed to whale's movement_speed
}	

x +=x_speed;
y +=y_speed;

//Collissions
if(place_meeting(x,y+1,oSolid)){
	if(keyboard_check_pressed(vk_up)){
		y_speed = -10;
	}else{
		y_speed = 0;
	}
}
x += x_speed;
y += y_speed;
move_and_collide(x_speed,y_speed,oSolid);

//Polishing up
if (place_meeting(x,y,oOctopus)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}
if (place_meeting(x,y,oObs1)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}
if (place_meeting(x,y,oObs2)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}
if (place_meeting(x,y,oTortoise)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}

if (place_meeting(x,y,oSeahorse)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}
if (place_meeting(x,y,oShark)){
	room_restart();
}
if(y>room_height or y<0 or x>room_width or x<0){
	room_restart();
}
