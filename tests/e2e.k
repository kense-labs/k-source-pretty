import std;
import source_pretty from "..";

fn main() {
    let flat = source_pretty::format_node(80, 4, 30, 3);
    assert(flat.ok && !flat.broken && flat.lines == 1);

    let brk = source_pretty::format_node(40, 16, 30, 3);
    assert(brk.ok && brk.broken && brk.lines == 4);

    let bad = source_pretty::format_node(0, 0, 10, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(source_pretty::pretty_diagnostic(bad.rc) == "invalid_pretty_dimensions");
    assert(source_pretty::pretty_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
