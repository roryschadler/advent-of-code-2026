import Utils
import DataStructures

test_input = """
57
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
76
"""

function parseinput(input::AbstractString)
    return map(i -> parse(Int, i), Utils.textblocktolines(input))
end

function puzzle1(input::AbstractString)
    id_list = parseinput(input)

    counts = DataStructures.DefaultDict(0)

    for i in id_list
        counts[i] += 1
    end

    top_3 = last(sort(collect(counts), by=last), 3)

    return prod(map(first, top_3))
end

function puzzle2(input::AbstractString)
    id_list = parseinput(input)

    counts = DataStructures.DefaultDict(0)

    for i in id_list
        counts[i] += 1
    end

    bottom_3 = last(sort(collect(counts), by=last, rev=true), 3)

    return prod(map(first, bottom_3))
end


input = test_input
input = Utils.readinput()

println("Puzzle 1: $(puzzle1(input))")
println("Puzzle 2: $(puzzle2(input))")
