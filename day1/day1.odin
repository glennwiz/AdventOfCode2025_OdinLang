package gnipahellir

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

the_value: int = 50
main :: proc() {

	data, isOk := os.read_entire_file("data.txt")
	defer delete(data)
	fmt.println(data)
	strs := string(data)
	fmt.println(strs)

	split := strings.split_lines(strs)
	fmt.println(split)
	ints: [dynamic]int
	dir: [dynamic]rune
	for v in split {
		if v == "" do continue
		num_str := v[1:]
		fmt.println("---", num_str)
		append(&dir, rune(v[0]))
		fmt.println(dir)
		fmt.println("--", num_str)
		append(&ints, strconv.atoi(num_str))
	}


	the_score := 0
	for s in split {
		if s == "" do continue
		dir := s[0]
		steps := strconv.atoi(s[1:])
		if dir == 'L' {
			r := tick_down(steps)
			the_score += r
		}
		if dir == 'R' {
			r := tick_up(steps)
			the_score += r
		}
	}


	fmt.println(the_score)
}

tick_up :: proc(a: int) -> int {
	c: int
	for i in 0 ..< a {
		the_value += 1
		the_value = the_value % 100
		if the_value == 0 {
			c += 1
		}
	}

	fmt.println("---", the_value)
	return c
}

tick_down :: proc(a: int) -> int {
	c: int
	for i in 0 ..< a {
		the_value -= 1
		if the_value == -1 {
			the_value = 99
		}

		if the_value == 0 {
			c += 1
		}
	}

	fmt.println("---", the_value)
	return c
}
