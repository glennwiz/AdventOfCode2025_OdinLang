package gnipahellir

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {

	data, isOk := os.read_entire_file("d_data.txt")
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

	for i in 0 ..< 1000 {
		//val := i % 100
		//fmt.println("--------", val)

	}

	for i := 999; i >= 0; i -= 1 {
		//val := i % 100
		//fmt.println("--------", val)
	}


	the_value: int = 50
	the_score := 0
	for s in split {
		if s == "" do continue
		dir := s[0]
		steps := strconv.atoi(s[1:])
		if dir == 'L' {
			the_value = (the_value - steps)
			fmt.println(the_value)
			l := the_value % 100
			fmt.println(s, "-----", l)
		}
		if dir == 'R' {
			the_value = (the_value + steps) % 100
			fmt.println(s, "-----", the_value)


		}
	}


	fmt.println(ints)

	x := -18
	xx := x % 100
	fmt.println(xx)
}
