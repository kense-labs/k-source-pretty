import std;
import source_pretty from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mw in 0..2 {
        let max_w = if mw == 0 { 0 } else { 20 };
        for ind in 0..4 {
            for fw in 0..4 {
                let iv = ind * 4;
                let fv = 8 + fw * 4;
                let exp = max_w > 0;
                let want_brk = iv + fv > max_w;
                let r = source_pretty::format_node(max_w, iv, fv, 3);
                let post = if exp {
                    r.rc == 0 && r.broken == want_brk && r.lines == (if want_brk { 4 } else { 1 })
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
