const std = @import("std");
pub fn main(init: std.process.Init) !void {
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &stdout_buffer);
    const stdout = &stdout_writer.interface;
    const string_object = "Ⱥ";
    _ = try stdout.write("Bytes that represents the string object: ");
    for (string_object) |char| {
        _ = try stdout.print("{x} ", .{char});
    }
    try stdout.flush();
}
