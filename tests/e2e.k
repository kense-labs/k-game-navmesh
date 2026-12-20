import std;
import game_navmesh from "..";

fn main() {
    let r = game_navmesh::find_polygon(15, 5, 3, 7);
    assert(r.ok && r.poly_id == 1);

    let e = game_navmesh::find_polygon(15, 5, 3, 5);
    assert(!e.ok && e.rc == 2);
    assert(game_navmesh::navmesh_diagnostic(e.rc) == "point_outside_walkable_navmesh");
    print("E2E OK");
}
