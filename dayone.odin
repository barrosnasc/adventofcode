package dayone

import "core:fmt"
import "core:os/os2"
import "core:strconv"
import "core:strings"
import "core:unicode/utf8"

INIT_DIAL :: 50
MIN_DIAL :: 0
MAX_DIAL :: 99

direction :: enum {
	LEFT,
	RIGHT,
}

main :: proc() {
	fpath := "./dayone_input.txt"
	lines := read_path_to_lines(fpath)

	for line in lines {
		runes := utf8.string_to_runes(line)
		if len(runes) == 0 {continue}
		// fmt.print(i, line, "\t", len(runes), "\t")
		direction: direction
		switch runes[0] {
		case 'L':
			direction = .LEFT
		case 'R':
			direction = .RIGHT
		}
		number_str := utf8.runes_to_string(runes[1:])
		number, ok := strconv.parse_int(number_str)
		rotation := number / MAX_DIAL
		fmt.print(" ", number, " ")
		if rotation > 0 {
			fmt.print(rotation % MAX_DIAL)
		}
		fmt.println()
	}
}

read_path_to_lines :: proc(fpath: string) -> []string {
	data, err := os2.read_entire_file_from_path(fpath, allocator = context.allocator)
	file := string(data)
	lines := strings.split_lines(file)
	return lines
}

