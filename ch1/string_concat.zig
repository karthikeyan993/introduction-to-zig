const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;

    var stdout_buffer: [1024]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &stdout_buffer);
    const stdout = &stdout_writer.interface;

    const str1 = "Zig is";
    const str2 = " awesome!";

    const str3 = try std.mem.concat(allocator, u8, &[_][]const u8{ str1, str2 });
    defer allocator.free(str3);

    try stdout.print("{s}\n", .{str3});
    try stdout.flush();
}
