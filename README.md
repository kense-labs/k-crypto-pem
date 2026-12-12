# k-crypto-pem

K 语言的文本密钥容器库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按标签读取连续 PEM 块，返回首个完整块和下一位置。校验标签配对及规范 Base64，不包含密钥解密。

## 使用

```k
import crypto_pem from "kense-labs/k-crypto-pem@main";
```

[实际接口](crypto_pem.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为四个标签的开闭组合及 Base64 尾部错误。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
