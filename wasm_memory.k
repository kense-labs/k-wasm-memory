namespace wasm_memory;

import std;
import .internal.wasm_memory_core;

struct LinearMemory {
    pages:     i64 = 1,
    max_pages: i64 = 4,
}

struct MemorySlice {
    ok:    bool = false,
    rc:    i64  = 0,
    start: i64  = 0,
    end:   i64  = 0,
}

inline fn memory_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "linear memory out-of-bounds access"; }
    return "linear memory grow exceeds max_pages";
}

inline fn read_range(m: const LinearMemory&, offset: i64, len: i64) -> MemorySlice {
    let total = wasm_memory_core::page_bytes(m.pages);
    if offset < 0 || len <= 0 || offset > total || len > total - offset {
        return MemorySlice { ok: false, rc: 1, .. };
    }
    return MemorySlice { ok: true, rc: 0, start: offset, end: offset + len };
}

inline fn grow_pages(m: LinearMemory&, delta: i64) -> i64 {
    if delta < 0 || m.pages + delta > m.max_pages { return 2; }
    m.pages += delta;
    return 0;
}
