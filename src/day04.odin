package main

import "core:fmt"
import "core:strings"
import "core:testing"

day04_matches_period :: proc(barcode: string, period: int) -> bool {
    for i in 0 ..< period {
        found_char := u8('?')
        for j := i; j < len(barcode); j += period {
            if barcode[j] == '?' {
                continue
            }
            if found_char != '?' && found_char != barcode[j] {
                return false
            }
            found_char = barcode[j]
        }
    }
    return true
}

day04_common :: proc(input: string) -> int {
    sum := 0
    input := input
    for line in strings.split_lines_iterator(&input) {
        for period in 1 ..= len(line) {
            if day04_matches_period(line, period) {
                sum += period
                break
            }
        }
    }

    return sum
}

day04_part1 :: proc(input: string) -> int {
    return day04_common(input)
}

day04_part2 :: proc(input: string) -> int {
    barcode, _ := strings.remove_all(input, "\n", allocator = context.temp_allocator)
    return day04_common(barcode)
}

day04 :: proc(input: string) {
    fmt.printf("\tpart 1: %d\n", day04_part1(input))
    fmt.printf("\tpart 2: %d\n", day04_part2(input))
}

DAY04_TEST_INPUT_1 :: `rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???`

DAY04_TEST_INPUT_2 :: `rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r`

@(test)
day04_part1_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day04_part1(DAY04_TEST_INPUT_1), 16)
}

@(test)
day04_part2_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day04_part2(DAY04_TEST_INPUT_2), 16)
}
