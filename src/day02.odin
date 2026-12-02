package main

import "core:fmt"
import "core:testing"

@(rodata)
DAY02_POS := [256]int{ 'r' = 0, 'o' = 1, 'y' = 2, 'g' = 3, 'b' = 4, 'v' = 5 }

DAY02_CYCLE :: `roygbv`
DAY02_CYCLE_LENGTH :: len(DAY02_CYCLE)

day02_part1 :: proc(input: string) -> int {
    index := 0
    for i in 0 ..< len(input) {
        target := DAY02_POS[input[i]]
        index += (target - index - 1) %% DAY02_CYCLE_LENGTH + 1
    }
    return index
}

@(rodata)
DAY02_SORT := [256]int{ 'r' = 0, 'v' = 1, 'b' = 2, 'g' = 3, 'y' = 4, 'o' = 5 }

day02_part2 :: proc(input: string) -> int {
    count : [DAY02_CYCLE_LENGTH]int
    for i in 0 ..< len(input) {
        count[DAY02_SORT[input[i]]] += 1
    }

    distance := 0
    previous_index := 0
    for n, index in count {
        if n == 0 {
            continue
        }

        distance += (previous_index - index + DAY02_CYCLE_LENGTH)
        distance += (n - 1) * DAY02_CYCLE_LENGTH

        previous_index = index
    }

    return distance
}

day02 :: proc(input: string) {
    fmt.printf("\tpart 1: %d\n", day02_part1(input))
    fmt.printf("\tpart 2: %d\n", day02_part2(input))
}

@(test)
day02_part01_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day02_part1("obbvb"), 16)
    testing.expect_value(t, day02_part1("roygbv"), 11)
    testing.expect_value(t, day02_part1("vbgyor"), 30)
    testing.expect_value(t, day02_part1("vvvvvv"), 35)
}

@(test)
day02_part02_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day02_part2("rybryb"), 32)
    testing.expect_value(t, day02_part2("vrvbvg"), 33)
    testing.expect_value(t, day02_part2("groovyyoyo"), 55)
    testing.expect_value(t, day02_part2("roygbvroygbvroygbv"), 103)
}
