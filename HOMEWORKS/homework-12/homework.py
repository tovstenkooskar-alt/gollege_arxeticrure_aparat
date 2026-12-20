from itertools import product


def expressions(a, b, c):
    f1 = not (a and b) or not (a or c)
    f2 = (a and b) or (not b and c)
    f3 = (a and b) or not c
    return int(bool(f1)), int(bool(f2)), int(bool(f3))


if __name__ == "__main__":
    print("A B C | F1 F2 F3")
    for a, b, c in product((0, 1), repeat=3):
        print(a, b, c, "|", *expressions(a, b, c), sep=" ")

    a, b, c = 3, 8, 4
    print("A=3 B=8 C=4")
    mixed = ((not (a & b)) | (not (a | c)),
             (a & b) | ((not b) & c),
             (a & b) | (not c))
    print("Смешанные операции:", *(bin(v) for v in mixed))
    assert tuple(map(int, mixed)) == (1, 0, 0)
    print("Логические:", *expressions(a, b, c))
    mask = 0b1111
    r1 = (~(a & b) | ~(a | c)) & mask
    r2 = ((a & b) | (~b & c)) & mask
    r3 = ((a & b) | ~c) & mask
    print("4-bit:", *(format(n, "04b") for n in (r1, r2, r3)))
