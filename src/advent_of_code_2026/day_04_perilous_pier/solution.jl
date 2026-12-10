import Utils

test_input1 = """
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
"""

test_input2 = """
rro??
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
?r??v?r
"""

QUESTION = '?'

function getshortestrepeat(pattern::AbstractString)
    max_len = length(pattern)

    for s = 1:max_len
        found = true
        for i in 1:s
            colors = pattern[i:s:end]
            if length(setdiff(colors, [QUESTION])) > 1
                found = false
                break
            end
        end
        if found
            return s
        end
    end
    return nothing
end

function puzzle1(input::AbstractString)::Int
    patterns = Utils.textblocktolines(input)

    total = 0

    for (i, p) in enumerate(patterns)
        @debug "Looking at pattern $p, line $i"
        shortestrepeat = getshortestrepeat(p)

        @debug "Shortest repeat for $p is $shortestrepeat"
        total += shortestrepeat
    end

    return total
end

function puzzle2(input::AbstractString)
    pattern = replace(input, r"\r?\n" => "")

    return getshortestrepeat(pattern)
end

input = test_input2
input = Utils.readinput()

println("Puzzle 1: $(puzzle1(input))")
println("Puzzle 2: $(puzzle2(input))")
