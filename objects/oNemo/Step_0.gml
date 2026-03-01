x += lengthdir_x(speed,direction);
y += sin(current_time/300)*0.5;
if(x <= 0 || x >= room_width){
	direction = 180 - direction;
	}