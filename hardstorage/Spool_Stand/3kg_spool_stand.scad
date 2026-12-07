// 3 KG Spool Stand
// MM measurements not ready at hand, but I have my Measureing Tape in inches.
SPOOL_WIDTH_STD = 37/8;//"4 5/8 inches" = 32/8 + 5/8 = 37/8
SPOOL_FREE_ROLL_HEIGHT_STD = 7;//"7 inches"

// Inch to MM Conversion
SPOOL_WIDTH_MM = 25.4 * SPOOL_WIDTH_STD;
SPOOL_FREE_ROLL_HEIGHT_MM = 25.4 * SPOOL_FREE_ROLL_HEIGHT_STD;

BASE_Z = 10;
BASE_Y = 200;
BASE_X = SPOOL_WIDTH_MM + 4*BASE_Z;

ARCH_Z = SPOOL_FREE_ROLL_HEIGHT_MM;

module base_frame()
{
difference()
{
    cube([BASE_X, BASE_Y, BASE_Z]);
    translate([2.5, 2.5, 0]) cube([BASE_X-5, BASE_Y-5, BASE_Z]);
}
}



module arch_primitive()
{

module arch_block()
{
linear_extrude(BASE_Z, center=false, convexity=0, twist=0, scale=1.0)
{
TOP_DIFF=3*BASE_Z;
ARCH_POINTS = [[0,0], [0, BASE_Y], [ARCH_Z, BASE_Y/2 + TOP_DIFF], [ARCH_Z, BASE_Y/2 - TOP_DIFF]];
offset(r=10)
polygon(ARCH_POINTS);
}
}

difference()
{
arch_block();
translate([BASE_Z,BASE_Z,0])
    scale([0.7,0.9,1.0])
        arch_block();
translate([ARCH_Z-BASE_Z, BASE_Y/2-BASE_Z/2, 0])
    cube([2*BASE_Z, BASE_Z, BASE_Z]);
}
}

module ArchFrame_Staging()
{
difference()
{
scale_z=.7;
scale_y=.9;
translate([BASE_Z,0,BASE_Z])
    rotate([0,-90,0])
        arch_primitive();
}
}

module reel_span()
{
translate([-BASE_Z,0,0])
difference()
{

reel_span_refined();
translate([BASE_Z,0,0])
    scale([1.1, 1.1, 1.1]) 
        cube([BASE_Z,2*BASE_Z,2*BASE_Z]);
translate([BASE_X,0,0])
    scale([1.1, 1.1, 1.1]) 
        cube([BASE_Z,2*BASE_Z,2*BASE_Z]);
}
}

module basic_span_block()
{

SPAN_POINTS = [[0,0],[BASE_X+2*BASE_Z,0],[BASE_X+2*BASE_Z, 4*BASE_Z],[0,4*BASE_Z]];
translate([0,BASE_Z,0])
        linear_extrude(height=BASE_Z)
            offset(r=4)
                polygon(SPAN_POINTS);
}

module stand_slot()
{
    scale([1.1, 1.1, 1.1]) 
        cube([BASE_Z,2*BASE_Z,2*BASE_Z+4]);
}

module reel_span_refined()
{
difference()
{
basic_span_block();
translate([BASE_Z,0,-4]) stand_slot();
translate([BASE_X,0,-4]) stand_slot();
translate([BASE_X/2+BASE_Z, -4*BASE_Z, 0]) cylinder(BASE_Z, BASE_X/2, BASE_X/2);
}
}

module reel_cap()
{
translate([0,0,-BASE_Z])
rotate([90,0,90])
difference()
{
cylinder(BASE_X, 2*BASE_Z, 2*BASE_Z);
translate([-2*BASE_Z, -3*BASE_Z, 0]) cube([4*BASE_Z, 4*BASE_Z, BASE_X]);
translate([-.5*BASE_Z, BASE_Z/2, 0]) scale([1.1, 1.1, 1.1]) cube([BASE_Z, BASE_Z, BASE_X]);
}
}

// printable calls
//arch_primitive();
//reel_span_refined();
/*translate([BASE_Z,4*BASE_Z,BASE_Z/2]) rotate([0,90,0])*/ reel_cap();

// STAGED ASSEMBLY - Possibly printable with supports.
//base_frame();
//ArchFrame_Staging();
//translate([BASE_X-BASE_Z,0,0]) ArchFrame_Staging();
//translate([-BASE_Z,BASE_Y/2+BASE_Z/2,ARCH_Z-2*BASE_Z]) rotate([90,0,0]) reel_span_refined();

