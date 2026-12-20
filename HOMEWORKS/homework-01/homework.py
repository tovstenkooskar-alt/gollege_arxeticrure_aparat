from itertools import product


def main():
    print("A B C | F1 F2 F3")
    for a, b, c in product((0, 1), repeat=3):
        first = not (a and b) or not (a or c)
        second = (a and b) or (not b and c)
        third = (a and b) or not c
        assert first == (not (a and b))
        assert second == (a if b else c)
        print(a, b, c, "|", int(first), int(second), int(third))

    print("Число, bin, hex, минимум 8 разрядов")
    for x in (0, 1, 127, 255, 256):
        print(x, bin(x), hex(x), f"{x:08b}")
    x, y = 0b1100, 0b1010
    print("И, ИЛИ, XOR, НЕ (4 бита)")
    for value in (x & y, x | y, x ^ y, ~x & 15):
        print(f"{value:04b}")
    print("Младший байт", hex(0x01234567 & 0xFF))
    print("Маска и сдвиг", bin((1 << 4) - 1), bin(x >> 2))
    print("x, ~x, -x в младших восьми разрядах")
    for x in (5, -12):
        print(*(f"{v & 255:08b}" for v in (x, ~x, -x)))
        assert ~x == -x - 1 and x + (-x) == 0


if __name__ == "__main__":
    main()
