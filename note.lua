local lfs = require("lfs")

non_note_table = {}
note_table = {}
non_note_table_index = 1
note_table_index = 1

function is_note_file(file_name)
    local lines = io.lines(file_name)
    for line in lines do
        if line == '---' then
            note_table[note_table_index] = io.open(file_name):read("*all")
            note_table_index = note_table_index + 1
            return true
        end
    end
    return false
end

function walk_note_files(dir_name)
    for file in lfs.dir(dir_name) do
        if file ~= "." and file ~= ".." then
            local full_path = dir_name .. "/" .. file
            local attr = lfs.attributes(full_path)
            
            if attr.mode == "directory" then
                print("Directory: " .. full_path)
                walk_note_files(full_path) -- Recursive call
            else
                print("File: " .. full_path)
                print("is_note_file: " .. tostring(is_note_file(full_path)))
            end
        end
    end
end

function parse_note_file()
    for _, line in ipairs(note_table) do
        print(line)
    end
end

walk_note_files(".")
parse_note_file()