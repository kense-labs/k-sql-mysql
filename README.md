# k-sql-mysql

K0603 · 兼容数据库驱动 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

MySQL 已认证连接的 COM_QUERY 发送和单列文本行解码，区分 NULL 与空字符串。调用方处理列定义、结果集结束和认证。

## 架构与安装

公开接口与实现位于 [`sql_mysql.k`](sql_mysql.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sql_mysql;`：

```sh
k add kense-labs/k-sql-mysql --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](sql_mysql.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：短字符串长度 0 到 15 与剩余字节数 0 到 15。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
