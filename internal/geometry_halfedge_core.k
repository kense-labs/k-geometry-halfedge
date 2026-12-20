namespace geometry_halfedge_core;

import std;

fn valid_id(id: i64, count: i64) -> bool {
    return id >= 0 && id < count;
}
