/* [판 (mm)] */
plate = [360, 310, 12];

/* [기둥 (mm)] */
post_d    = 44;
post_h    = 37;
post_back = 27;

/* [모서리 (mm)] */
edge_r = 1;

hull() for (x = [edge_r, plate.x - edge_r], y = [edge_r, plate.y - edge_r], z = [edge_r, plate.z - edge_r])
    translate([x, y, z]) sphere(edge_r, $fn = 128);

translate([plate.x / 2, plate.y - post_back, plate.z - edge_r]) hull() {
    cylinder(d = post_d, h = post_h, $fn = 128);
    translate([0, 0, post_h]) rotate_extrude($fn = 128) translate([post_d / 2 - edge_r, 0]) circle(edge_r);
}
