from mojo_snappy import compress_view


def main() raises:
    var src: List[UInt8] = [1, 2, 3]
    var dst = List[UInt8](length=64, fill=0)
    var block = compress_view(src, dst)
    dst.append(0)
    print(block[0])
