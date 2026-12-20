import std;
import geometry_halfedge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let n2_vals:  const i64[4] = [0, 1, 2, -1];
    let tw3_vals: const i64[4] = [0, 1, 3, -1];
    for i in 0..4 {
        for j in 0..4 {
            var m = geometry_halfedge::HalfEdgeMesh { count: 6, .. };
            m.next[0] = 1; m.next[1] = 2; m.next[2] = n2_vals[i];
            m.next[3] = 4; m.next[4] = 5; m.next[5] = 3;
            m.twin[0] = 3; m.twin[3] = tw3_vals[j];
            let exp = n2_vals[i] == 0 && tw3_vals[j] == 0;
            let r = geometry_halfedge::next_edge(m, 0);
            let post = if exp { r.rc == 0 && r.next_id == 1 && r.twin_id == 3 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
