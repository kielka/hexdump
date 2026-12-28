const std = @import("std");
const Io = std.Io;

const xxd = @import("xxd");

fn hexDigit(nibble: u8) u8 {
    return switch (nibble) {
        0...9 => '0' + nibble,
        10...15 => 'a' + (nibble - 10),
        else => unreachable,
    };
}

fn u8ashex(char: u8) [2]u8 {
    return .{ hexDigit(char / 16), hexDigit(char % 16) };
}

pub fn readfile(io: Io, filename: []const u8) !void {
    const file = try Io.Dir.cwd().openFile(io, filename, .{});
    defer file.close(io);

    var buff: [1024]u8 = undefined;
    var file_reader = file.reader(io, &buff);
    const reader = &file_reader.interface;

    while (reader.takeByte()) |byte| {
        // std.debug.print("{x} ", .{byte});
        // std.debug.print("{}{} ", .{ byte / 16, byte % 16 });
        std.debug.print("{any} ", .{u8ashex(byte)});
        std.debug.print("{c} ", .{byte});
        std.debug.print("\n", .{});
    } else |err| switch (err) {
        error.EndOfStream => {
            std.debug.print("\n", .{});
        },
        else => return,
    }
}

pub fn main(init: std.process.Init) !void {
    const arena: std.mem.Allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);

    if (args.len >= 2) {
        const filename = args[1];

        std.debug.print("file: {s}\n", .{filename});
        try readfile(init.io, filename);
        // add more guiderails : )
    } else {
        std.debug.print("Invalid use\nTry ./xxd <FILE>", .{});
    }
}
