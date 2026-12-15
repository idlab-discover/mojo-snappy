"""Raw Snappy compression and decompression in Mojo."""
from .codec import (
    EncoderWorkspace,
    compress,
    compress_into,
    compress_view,
    decompress,
    decompress_into,
    decompress_view,
    max_compressed_length,
    uncompressed_length,
)
