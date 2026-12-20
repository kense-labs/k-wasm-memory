import std;
import wasm_memory from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs = [-1, 0, 65535, 65536];
    let lens = [0, 1, 2, 65536];
    for pg in 0..3 {
        for oi in 0..4 {
            for li in 0..4 {
                let off = offs[oi];
                let ln = lens[li];
                let m = wasm_memory::LinearMemory { pages: pg, max_pages: 4 };
                let tot = pg * 65536;
                let exp = off >= 0 && ln > 0 && off <= tot && ln <= tot - off;
                let r = wasm_memory::read_range(m, off, ln);
                let post = if exp { r.rc == 0 && r.start == off && r.end == off + ln } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
