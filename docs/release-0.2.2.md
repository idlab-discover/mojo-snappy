# mojo-snappy 0.2.2

This version targets Linux x86-64 with Mojo 1.3.0. Rebuild precompiled
consumers with the same compiler. Projects staying on Mojo 1.2.0 can use
[0.2.1](release-0.2.1.md).

## Changes since 0.2.1

- Reuse an `EncoderWorkspace` across calls to keep the encoder match table.
  Literal-only tiny inputs skip table allocation.
- Use `compress_view`, `EncoderWorkspace.compress_view` and `decompress_view`
  to get a mutable span over the written prefix of a destination buffer.
  The view borrows only the destination, so the input and workspace can be
  reused immediately.
- The decoder tracks both possible sources of a copy. The codec specializes
  little-endian loads and checks buffer dimensions at compile time.

## Verification

Run the [locked checks](distribution.md#build-and-validate) to test source
and precompiled imports, PyArrow and cramjam interoperability, and an isolated
Conda installation. The origin regression test checks that the compiler rejects
a view used after appending to its destination list.
