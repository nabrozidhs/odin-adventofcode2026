package main

import "core:fmt"
import "core:testing"

Day03_Forest :: struct {
    trees: string,
    size: [2]int,
}

day03_forest_has_tree :: proc(forest: Day03_Forest, pos: [2]int) -> bool {
    if 0 <= pos.x && pos.x < forest.size.x && 0 <= pos.y && pos.y < forest.size.y {
        return forest.trees[pos.x + pos.y * (forest.size.x + 1)] == '#'
    }
    return false
}

day03_has_square :: proc(forest: Day03_Forest, start: [2]int, distance: [2]int) -> bool {
    return day03_forest_has_tree(forest, start + distance) &&
    day03_forest_has_tree(forest, { start.x + distance.x - distance.y, start.y + distance.x + distance.y }) &&
    day03_forest_has_tree(forest, { start.x - distance.y, start.y + distance.x })
}

day03_parse :: proc(input: string) -> Day03_Forest {
    forest := Day03_Forest { trees = input }
    y := 0
    x := 0
    for c in input {
        if c == '\n' {
            if x == 0 {
                break
            }
            y += 1
            forest.size.x = x
            x = 0
            continue
        }
        x += 1
    }
    forest.size.y = (y + 1)
    return forest
}

day03_common :: proc(input: string, rotated: bool) -> int {
    forest := day03_parse(input)

    count := 0
    for y in 0 ..< (forest.size.y - 1) {
        for x in 0 ..< (forest.size.x - 1) {
            if !day03_forest_has_tree(forest, { x, y }) {
                continue
            }
            for distance in 1 ..< (forest.size.x - x) {
                for distance_x in (rotated? 1: distance) ..= distance {
                    if day03_has_square(forest, {x, y}, { distance_x, distance_x - distance }) {
                        count += 1
                    }
                }
            }
        }
    }

    return count
}

day03_part1 :: proc(input: string) -> int { return day03_common(input, false) }
day03_part2 :: proc(input: string) -> int { return day03_common(input, true) }

day03 :: proc(input: string) {
    fmt.printf("\tpart 1: %d\n", day03_part1(input))
    fmt.printf("\tpart 2: %d\n", day03_part2(input))
}

@(test)
day03_part01_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day03_part1("#...#\n.....\n.....\n.....\n#...#"), 1)
    testing.expect_value(t, day03_part1(".#..#\n.....\n.....\n.#..#\n....."), 1)
    testing.expect_value(t, day03_part1("#####\n#####\n#####\n#####\n#####"), 30)
}

@(test)
day03_part02_test :: proc(t: ^testing.T) {
    testing.expect_value(t, day03_part2("#...#\n.....\n.....\n.....\n#...#"), 1)
    testing.expect_value(t, day03_part2(".#...\n....#\n.....\n#....\n...#."), 1)
    testing.expect_value(t, day03_part2("#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#"), 6)
    testing.expect_value(t, day03_part2("#######\n#######\n#######\n#######\n#######\n#######\n#######"), 196)
}
