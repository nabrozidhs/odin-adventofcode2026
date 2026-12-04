package main

import "core:fmt"
import "core:os"
import "core:strings"

DAYS := [?]proc(input: string){
    day01,
    day02,
    day03,
    day04,
}

main :: proc() {
    for day, i in DAYS {
        path := fmt.tprintf("day%02d.txt", i + 1)
        input, err := os.read_entire_file(path, context.temp_allocator)
        defer free_all(context.temp_allocator)
        if err != nil {
            os.print_error(os.stderr, err, fmt.tprintf("failed to read %s", path))
            os.exit(1)
        }
        fmt.printf("Day %02d\n", i + 1)
        day(strings.trim_space(string(input)))
        fmt.printf("\n")
    }
}
