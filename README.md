# Mojo 并行计算

## 简介

展示 Mojo 的 SIMD 并行计算能力，这是 Mojo 相比 Python 最大的性能优势之一。

## 启动

```bash
mojo run parallel_demo.mojo
```

## 教程

### SIMD 并行

```mojo
@simd
for i in range(1000):
    sum += i
```

`@simd` 装饰器告诉编译器使用 SIMD 指令集，一次性处理多个数据，显著提升性能。
