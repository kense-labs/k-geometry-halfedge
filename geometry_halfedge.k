namespace geometry_halfedge;

import std;
import .internal.geometry_halfedge_core;

struct HalfEdgeMesh {
    count: i64     = 0,
    next:  i64[16] = [-1; 16],
    twin:  i64[16] = [-1; 16],
}

struct EdgeStep {
    ok:      bool = false,
    rc:      i64  = 0,
    next_id: i64  = -1,
    twin_id: i64  = -1,
}

inline fn halfedge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "edge_index_out_of_range"; }
    if rc == 2 { return "broken_triangle_cycle"; }
    return "broken_twin_involution";
}

inline fn next_edge(m: HalfEdgeMesh&, edge_id: i64) -> EdgeStep {
    if m.count <= 0 || m.count > 16 || !geometry_halfedge_core::valid_id(edge_id, m.count) {
        return EdgeStep { ok: false, rc: 1, .. };
    }
    let n1 = m.next[edge_id & 15];
    if !geometry_halfedge_core::valid_id(n1, m.count) { return EdgeStep { ok: false, rc: 2, .. }; }
    let n2 = m.next[n1 & 15];
    if !geometry_halfedge_core::valid_id(n2, m.count) { return EdgeStep { ok: false, rc: 2, .. }; }
    let n3 = m.next[n2 & 15];
    if n3 != edge_id {
        return EdgeStep { ok: false, rc: 2, .. };
    }
    let tw = m.twin[edge_id & 15];
    if tw >= 0 {
        if !geometry_halfedge_core::valid_id(tw, m.count) || tw == edge_id || m.twin[tw & 15] != edge_id {
            return EdgeStep { ok: false, rc: 3, .. };
        }
    }
    return EdgeStep { ok: true, rc: 0, next_id: n1, twin_id: tw };
}
