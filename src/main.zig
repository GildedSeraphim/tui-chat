const std = @import("std");
const c = @cImport({
    @cInclude("openssl/evp.h");
    @cInclude("openssl/rand.h");
});

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
}
