const std = @import("std");
const zelf_build = @import("zelf");

pub fn build(b: *std.Build) void {
    const zelf_dep = b.dependencyFromBuildZig(zelf_build, .{});

    const sdk = b.option(
        []const u8,
        "ps5-sdk",
        "Path to the PS5 Payload SDK",
    ) orelse b.graph.environ_map.get("PS5_PAYLOAD_SDK") orelse
        "/opt/ps5-payload-sdk";

    const host = b.option([]const u8, "host", "PS5 address") orelse "ps5";
    const port = b.option([]const u8, "port", "ELF loader port") orelse "9021";

    const elf = zelf_build.addPayload(b, zelf_dep.builder, .{
        .name = "my-payload",
        .root = b.path("src/main.zig"),
        .sdk = sdk,
    });

    const send_step = b.step("send", "Build and send the payload");
    send_step.dependOn(&zelf_build.addSend(b, elf, host, port).step);
}
