module main
import os

fn main() {
    mut m := map[int]int{}

    input := os.read_lines('input.txt')!
    for value in input {
        number := value.int()
        m[number] = m[number] + 1
    }

    mut codes := [3]int{}
    mut values := [3]int{}

    for key, value in m {
        for i, v in values {
           if value > v {
              values[i] = value  
              codes[i] = key  
              break
            } 

        }
    }

    println(codes[0] * codes[1] * codes[2])

}
