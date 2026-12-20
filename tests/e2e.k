import std;
import geometry_halfedge from "..";

fn main() {
    var m = geometry_halfedge::HalfEdgeMesh { count: 6, .. };
    m.next[0] = 1; m.next[1] = 2; m.next[2] = 0;
    m.next[3] = 4; m.next[4] = 5; m.next[5] = 3;
    m.twin[0] = 3; m.twin[3] = 0;
    let s = geometry_halfedge::next_edge(m, 0);
    assert(s.ok && s.next_id == 1 && s.twin_id == 3);

    m.next[2] = 1; // break 3-cycle
    let bad = geometry_halfedge::next_edge(m, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_halfedge::halfedge_diagnostic(bad.rc) == "broken_triangle_cycle");
    print("E2E OK");
}
