namespace source_pretty;

import std;
import .internal.source_pretty_core;

struct PrettyPlan {
    ok:     bool = false,
    rc:     i64  = 0,
    broken: bool = false,
    lines:  i64  = 0,
}

inline fn pretty_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pretty_dimensions"; }
    return "unknown_error";
}

inline fn format_node(max_width: i64, indent: i64, flat_width: i64, child_count: i64) -> PrettyPlan {
    if max_width <= 0 || indent < 0 || flat_width < 0 || child_count <= 0 {
        return PrettyPlan { ok: false, rc: 1, .. };
    }
    let fits_flat = indent + flat_width <= max_width;
    if fits_flat {
        return PrettyPlan { ok: true, rc: 0, broken: false, lines: 1 };
    }
    return PrettyPlan { ok: true, rc: 0, broken: true, lines: source_pretty_core::broken_lines(child_count) };
}
