#!/usr/bin/env texlua

-- l3build check           runs the tests
-- l3build doc             compiles the manual
-- l3build ctan            packs the CTAN archive
-- l3build tag vX.Y        sets version and date in the files
bundle = ""
module = "uvl2tex"
ctanpkg = module

sourcefiles = {"*.sty", "*.cfg", module .. "-doc.tex"}
installfiles = {"*.sty", "*.cfg"}
textfiles = {"README.md", "LICENSE"}
packtdszip = false
flatten = true

testfiledir = "tests"
testsuppdir = testfiledir .. "/support"
checkengines = {"pdftex", "luatex"}
checkruns = 1

typesetfiles = {module .. "-doc.tex"}
docfiles = {module .. "-doc.ist"}
indexstyle = module .. "-doc.ist"
-- the manual and the tests use xlistings and code-link, from the submodule
local function xlistings(dir)
    cp("*.sty", "xlistings", dir)
    cp("*.cfg", "xlistings/langs", dir)
    return 0
end
function docinit_hook() return xlistings(typesetdir) end
function checkinit_hook() return xlistings(testdir) end

tagfiles = {"*.sty", "*-doc.tex"}
function update_tag(file, content, tagname, tagdate)
    local version = tagname:gsub("^v", "")
    content = content:gsub("(\\ProvidesExplPackage{.-}){.-}{.-}", "%1{" .. tagdate .. "}{" .. version .. "}")
    return (content:gsub("Version v[%d.]+ \\textendash{} [%d/]+",
        "Version v" .. version .. " \\textendash{} " .. tagdate:gsub("-", "/")))
end
