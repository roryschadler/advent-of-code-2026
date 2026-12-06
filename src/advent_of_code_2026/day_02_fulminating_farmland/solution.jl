import Utils

test_input1 = "obbvb"
test_input2 = "roygbv"
test_input3 = "vbgyor"
test_input4 = "vvvvvv"
test_input5 = "rybryb"
test_input6 = "vrvbvg"
test_input7 = "groovyyoyo"
test_input8 = "roygbvroygbvroygbv"

IDXS = Dict(
    'r' => 0,
    'o' => 1,
    'y' => 2,
    'g' => 3,
    'b' => 4,
    'v' => 5,
)

function parseinput(input::AbstractString)
    return [IDXS[i] for i in strip(input)]
end

function score(path::Vector{Int})::Int
    dist = 0
    loc = 0

    for p in path
        d = p - loc
        if p <= loc
            d += 6
        end
        dist += d
        @debug "At $loc, going to $p in $d steps"

        loc = p
    end

    return dist
end

function puzzle1(input::AbstractString)
    path = parseinput(input)

    dist = score(path)

    return dist
end

STEPS = [5, 4, 3, 2, 1, 0]

function pickbeststep(start::Int, loc_count::Vector{Int})
    for i in circshift(STEPS, start+1)
        if loc_count[i+1] > 0
            return i
        end
    end

    return nothing
end

function puzzle2(input::AbstractString)
    input_path = parseinput(input)

    loc_count = zeros(Int, 6)

    for p in input_path
        loc_count[p+1] += 1
    end

    loc = pickbeststep(0, loc_count)
    path = Vector{Int}()

    while !isnothing(loc)
        append!(path, fill(loc, loc_count[loc+1]))
        loc_count[loc+1] = 0
        loc = pickbeststep(loc, loc_count)
    end

    dist = score(path)

    return dist
end

input = test_input8
input = Utils.readinput()

println("Puzzle 1: $(puzzle1(input))")
println("Puzzle 2: $(puzzle2(input))")
