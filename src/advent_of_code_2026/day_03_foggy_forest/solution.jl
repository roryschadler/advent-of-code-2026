import Utils

# For example, each of these small maps contains one square:

test_input1 = """
#...#
.....
.....
.....
#...#
"""

test_input2 = """
.#..#
.....
.....
.#..#
.....
"""

test_input3 = """
.....
.....
.##..
.##..
.....
"""

test_input4 = """
#.###
.##.#
##.##
.#.#.
.##.#
"""

# These maps each contain two squares:

test_input5 = """
#..#
.##.
.##.
#..#
"""

test_input6 = """
#...#
.....
..#.#
.....
#.#.#
"""

test_input7 = """
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
"""

test_input8 = """
.##..
.##.#
.....
#.##.
..##.
"""

# This map contains _`5`_ squares (four small and one large):

test_input9 = """
#.#.#
.....
#.#.#
.....
#.#.#
"""

# This map contains _`30`_ squares:

test_input10 = """
#####
#####
#####
#####
#####
"""

TREE = '#'
GROUND = '.'

function parseinput(input::AbstractString)
    forest = Utils.textblocktomatrix(input)

    return forest
end

function puzzle1(input::AbstractString)
    forest = parseinput(input)
    (x_max, y_max) = size(forest)

    n_squares = 0
    for i in findall(isequal(TREE), forest)
        x = i[1]
        y = i[2]
        max_s = min(y_max - y, x_max - x)
        for s = 1:max_s
            if (forest[x+s, y] == TREE && forest[x, y+s] == TREE && forest[x+s, y+s] == TREE)
                n_squares += 1
            end
        end
    end

    return n_squares
end

test_input11 = """
#...#
.....
.....
.....
#...#
"""

test_input12 = """
.#...
....#
.....
#....
...#.
"""

test_input13 = """
..#..
.....
#...#
.....
..#..
"""

test_input14 = """
....#..
.......
#......
.......
......#
.......
..#....
"""

test_input15 = """
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
"""

test_input16 = """
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
"""

test_input17 = """
#.###
.##.#
##.##
.#.#.
.##.#
"""

test_input18 = """
#######
#######
#######
#######
#######
#######
#######
"""

function issquare(forest::Matrix{Union{Missing,Char}}, x::Int, y::Int, a::Int, b::Int)
    return forest[x+a, y+b] == TREE && forest[x-b, y+a] == TREE && forest[x-b+a, y+a+b] == TREE
end

function puzzle2(input::AbstractString)
    forest = parseinput(input)
    (x_max, y_max) = size(forest)

    n_squares = 0
    for i in findall(isequal(TREE), forest)
        x = i[1]
        y = i[2]
        for s = 1:x_max
            for a = 1:s
                b = s - a
                @debug "Looking for square at ($x, $y) with offset a=$a, b=$b"
                if x + a > x_max || x - b < 1 || y + a + b > y_max
                    continue
                end
                if issquare(forest, x, y, a, b)
                    n_squares += 1
                end
            end
        end
    end

    return n_squares
end

# input = test_input18
input = Utils.readinput()

println("Puzzle 1: $(puzzle1(input))")
println("Puzzle 2: $(puzzle2(input))")
