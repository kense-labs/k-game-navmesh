import std;
import game_navmesh from "..";

fn main() {
    let r = game_navmesh::find_polygon(15, 5, 3, 7);
    assert(r.ok && r.poly_id == 1);

    let e = game_navmesh::find_polygon(15, 5, 3, 5);
    assert(!e.ok && e.rc == 2);
    assert(game_navmesh::navmesh_diagnostic(e.rc) == "point_outside_walkable_navmesh");
    assert(game_navmesh::navmesh_diagnostic(0) == "ok");
    assert(game_navmesh::navmesh_diagnostic(1) == "invalid_navmesh_poly_count");
    assert(game_navmesh::navmesh_diagnostic(2) == "point_outside_walkable_navmesh");
    assert(game_navmesh::navmesh_diagnostic(99) == "unknown_error");
    let cov_r_1 = game_navmesh::find_polygon(15, 5, 0, 7);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
