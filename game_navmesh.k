namespace game_navmesh;

import std;
import .internal.game_navmesh_core;

struct NavQueryResult {
    ok:      bool = false,
    rc:      i64  = 0,
    poly_id: i64  = -1,
}

inline fn navmesh_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_navmesh_poly_count"; }
    if rc == 2 { return "point_outside_walkable_navmesh"; }
    return "unknown_error";
}

inline fn find_polygon(px: i64, py: i64, poly_count: i64, walkable_mask: i64) -> NavQueryResult {
    if poly_count <= 0 || poly_count > 8 {
        return NavQueryResult { ok: false, rc: 1, .. };
    }
    for i in 0..poly_count {
        if ((walkable_mask >> i) & 1) == 1 && game_navmesh_core::in_poly_box(px, py, i) {
            return NavQueryResult { ok: true, rc: 0, poly_id: i };
        }
    }
    return NavQueryResult { ok: false, rc: 2, poly_id: -1 };
}
