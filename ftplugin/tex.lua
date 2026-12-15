-- Max line size is 80 characters
vim.bo.textwidth = 80

-- Enable spell check
vim.wo.spell = true

vim.wo.wrap = true
vim.wo.linebreak = true
vim.wo.breakindent = true -- Intent wrapped lines


-- Concealing = renders math formulae, citations etc. on the editor
vim.wo.conceallevel = 2

-- Conceal only in normal an command mode
vim.wo.concealcursor = "nc"

-- What to conceal
-- (a=accents, b=bold/italic, d=delimiters, g=greek, m=math)
vim.g.tex_conceal = "abdmg"

vim.bo.makeprg = "latexmk -pdf -file-line-error -interaction=nonstopmode -synctex=1"
vim.bo.errorformat = "%f:%l: %m,%-G%.%#"

-- Normally, to vertically move on a wrapped line you would use gj and gk
-- With this you can use j and k directly
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { buffer = true, expr = true, silent = true, desc = "Down (visual line)" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { buffer = true, expr = true, silent = true, desc = "Up (visual line)" })
