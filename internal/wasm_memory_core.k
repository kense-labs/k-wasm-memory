namespace wasm_memory_core;

import std;

inline fn page_bytes(pages: i64) -> i64 {
    return pages * 65536;
}
