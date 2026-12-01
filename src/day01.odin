package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:testing"

day01_common :: proc(input: string, sort_proc: proc (lhs, rhs: slice.Map_Entry(u64, u64)) -> bool) -> u64 {
    count := make(map[u64]u64, allocator = context.temp_allocator)

    input := input
    for line in strings.split_lines_iterator(&input) {
        parsed, ok := strconv.parse_u64(line, 10)
        if !ok {
            break
        }
        count[parsed] += 1
    }

    frequencies, freq_err := slice.map_entries(count, allocator = context.temp_allocator)
    if freq_err != nil {
        os.print_error(os.stderr, freq_err, "could not create frequencies")
        os.exit(1)
    }

    slice.sort_by(frequencies, sort_proc)

    return frequencies[0].key * frequencies[1].key * frequencies[2].key
}

day01_part1 :: proc(input: string) -> u64 {
    return day01_common(input, proc(lhs, rhs: slice.Map_Entry(u64, u64)) -> bool {
        return lhs.value > rhs.value
    })
}

day01_part2 :: proc(input: string) -> u64 {
    return day01_common(input, proc(lhs, rhs: slice.Map_Entry(u64, u64)) -> bool {
        return lhs.value < rhs.value
    })
}

day01 :: proc(input: string) {
    fmt.printf("Day01 part 1: %d\n", day01_part1(input))
    fmt.printf("Day01 part 2: %d\n", day01_part2(input))
}

DAY01_TEST_INPUT :: `57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76`

@(test)
day01_part01_test :: proc(t: ^testing.T) {
    result := day01_part1(DAY01_TEST_INPUT)
    testing.expect_value(t, result, 186276)
}

@(test)
day01_part02_test :: proc(t: ^testing.T) {
    result := day01_part2(DAY01_TEST_INPUT)
    testing.expect_value(t, result, 193050)
}
