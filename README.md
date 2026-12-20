# k-wasm-memory

K1047 · 线性内存视图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WASM 线性内存视图，按 64KiB 页容量校验偏移与长度，杜绝越界读写并支持受限扩容。

## 架构与安装

根门面 [`wasm_memory.k`](wasm_memory.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_memory;`：

```sh
k add kense-labs/k-wasm-memory --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_memory.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页数 0..3、读取偏移与长度组合共 48 组线性内存边界校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
