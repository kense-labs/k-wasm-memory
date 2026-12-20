import std;
import wasm_memory from "..";

fn main() {
    var m = wasm_memory::LinearMemory { pages: 1, max_pages: 2 };
    let r = wasm_memory::read_range(m, 65500, 36);
    assert(r.ok && r.start == 65500 && r.end == 65536);

    let oob = wasm_memory::read_range(m, 65500, 37);
    assert(!oob.ok && oob.rc == 1);
    assert(wasm_memory::memory_diagnostic(oob.rc) == "linear memory out-of-bounds access");

    assert(wasm_memory::grow_pages(m, 1) == 0 && m.pages == 2);
    assert(wasm_memory::grow_pages(m, 1) == 2);
    assert(wasm_memory::memory_diagnostic(99) == "linear memory grow exceeds max_pages");
    print("E2E OK");
}
