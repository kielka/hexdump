const std = @import("std");
const Io = std.Io;

const xxd = @import("xxd");

pub fn readfile(io: Io, filename: []const u8) !void {
    const file = try Io.Dir.cwd().openFile(io, filename, .{});
    defer file.close(io);

    var buff: [1024]u8 = undefined;
    var file_reader = file.reader(io, &buff);
    const reader = &file_reader.interface;

    while (try reader.takeDelimiter('\n')) |line| {
        std.debug.print("{s}\n", .{line});
    }
}

pub fn main(init: std.process.Init) !void {
    const arena: std.mem.Allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    const io = init.io;

    if (args.len >= 2) {
        const filename = args[1];

        try readfile(io, "test.txt");
        std.debug.print("file: {s}\n", .{filename});
    } else {
        std.debug.print("Invalid use\nTry ./xxd <FILE>", .{});
    }
}
