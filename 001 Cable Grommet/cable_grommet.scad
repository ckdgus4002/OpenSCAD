/* [치수 (mm)] */
diameter = 47.6;
height   = 35.4;
gap      = 45;

/* [Hidden] */
$fn = 128;

rotate_extrude(angle = 360 - gap) square([diameter / 2, height]);
