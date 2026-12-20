# k-crypto-pem

K0323 · 文本密钥容器 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按标签读取连续 PEM 块，返回首个完整块和下一位置。校验标签配对及规范 Base64，不包含密钥解密。

## 架构与安装

公开接口与实现位于 [`crypto_pem.k`](crypto_pem.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import crypto_pem;`：

```sh
k add kense-labs/k-crypto-pem --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](crypto_pem.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四个标签的开闭组合及 Base64 尾部错误。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
