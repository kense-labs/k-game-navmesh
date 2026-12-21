namespace game_navmesh_core;

import std;

inline fn in_poly_box(px: i64, py: i64, poly_id: i64) -> bool {
    let x0 = poly_id * 10;
    let x1 = x0 + 10;
    return px >= x0 && px <= x1 && py >= 0 && py <= 10;
}
