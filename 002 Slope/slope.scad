include <BOSL2/std.scad>

/* [경사로 (mm)] */
width  = 400;
slope  = [[0, 0], [177.5, 15.5], [348, 46.5], [500, 85]];
back_r = 15;

/* [옆벽 (mm)] */
wall_h = 85;
wall_t = 18;

/* [모서리 (mm)] */
edge_r = 3;

/* [Hidden] */
top  = slope[len(slope) - 1];
full = width + 2 * wall_t;
high = max(top.y, wall_h);
arc  = [for (a = [0 : -5 : -90]) [top.x - back_r + back_r * cos(a), back_r + back_r * sin(a)]];

module side(pts, w) rotate([90, 0, 0]) linear_extrude(w, center = true) polygon(pts);

module body() {
    side(concat(slope, arc), width);
    for (s = [-1, 1])
        translate([0, s * (width + wall_t) / 2, 0]) side(concat([[0, 0], [0, wall_h], [top.x, wall_h]], arc), wall_t);
    side([[-2 * edge_r, -2 * edge_r], [top.x + 2 * edge_r, -2 * edge_r], [top.x + 2 * edge_r, high + 2 * edge_r], [top.x, high + 2 * edge_r],
          [top.x, back_r], [top.x - back_r, back_r], [top.x - back_r, 0], [-2 * edge_r, 0]], full);
}

module ball() spheroid(edge_r, style = "aligned", $fn = 16);

intersection() {
    minkowski() { minkowski_difference() { body(); ball(); } ball(); }
    side(concat([[-1, 0], [-1, high + 1], [top.x, high + 1]], arc), full + 2);
}
