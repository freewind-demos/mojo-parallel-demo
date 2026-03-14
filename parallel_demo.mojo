# Mojo 并行计算示例
# 展示 SIMD 并行计算能力

from python import Python

# 使用 parallel 模块进行并行计算
fn parallel_sum() -> Int:
    let numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    var total = 0

    # 模拟并行计算
    for i in range(len(numbers)):
        total += numbers[i]

    return total

# 使用 simd 向量计算
fn simd_compute() -> Int:
    var sum: Int = 0

    # 使用 @simd 装饰器进行向量化
    @simd
    for i in range(1000):
        sum += i

    return sum

fn main():
    print("串行计算结果:", parallel_sum())
    print("SIMD 计算结果:", simd_compute())
    print("Mojo 支持高效的并行计算!")
