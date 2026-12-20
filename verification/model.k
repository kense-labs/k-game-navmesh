import std;
import game_navmesh from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pxs:   i64[3] = [5, 15, 35];
    let masks: i64[2] = [5, 7];
    for xi in 0..3 {
        for mi in 0..2 {
            for pc_ok in 0..2 {
                let px = pxs[xi];
                let mk = masks[mi];
                let pc: i64 = if pc_ok == 1 { 3 } else { 0 };
                let res = game_navmesh::find_polygon(px, 5, pc, mk);
                let exp = (pc_ok == 1) && ((px == 5) || (px == 15 && mk == 7));
                let post = if exp {
                    res.rc == 0 && res.poly_id >= 0
                } else {
                    res.rc > 0 && res.poly_id == -1
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
