# Neovim Cheatsheet

`<leader>` = `Space`. Open this sheet with `Space ?`. Close with `q`.
Edit this file freely. Changes save when you close it.

## Basic movement

| Keys          | Action                                   |
| ------------- | ---------------------------------------- |
| `h j k l`     | left, down, up, right                    |
| `w` / `b`     | next / previous word start               |
| `e` / `ge`    | next / previous word end                 |
| `W B E`       | same, but words split only by spaces     |
| `0` / `^`     | line start / first non-blank character   |
| `$`           | line end                                 |
| `f x` / `F x` | jump to next / previous `x` on line      |
| `t x` / `T x` | jump to just before next / previous `x`  |
| `;` / `,`     | repeat last `f t F T` forward / backward |
| `%`           | jump to matching bracket                 |
| `5j`          | move 5 lines down (count + motion)       |

## File and screen

| Keys                | Action                              |
| ------------------- | ----------------------------------- |
| `gg` / `G`          | first / last line                   |
| `42G` or `:42`      | go to line 42                       |
| `Ctrl-d` / `Ctrl-u` | half page down / up                 |
| `Ctrl-f` / `Ctrl-b` | full page down / up                 |
| `{` / `}`           | previous / next empty line (block)  |
| `H` / `M` / `L`     | top / middle / bottom of screen     |
| `zz` / `zt` / `zb`  | put cursor line center / top / bottom |

## Search in the current file

| Keys          | Action                                 |
| ------------- | -------------------------------------- |
| `/text`       | search forward                         |
| `?text`       | search backward                        |
| `n` / `N`     | next / previous match                  |
| `*` / `#`     | search word under cursor fwd / back    |
| `Esc`         | clear search highlight                 |
| `Space /`     | fuzzy search in current buffer         |

## Jump history

| Keys       | Action                                         |
| ---------- | ---------------------------------------------- |
| `Ctrl-o`   | jump back (after `grd`, `gg`, search, ...)     |
| `Ctrl-i`   | jump forward                                   |
| `Ctrl-^`   | toggle to previous buffer (alternate file)     |
| `` `. ``   | go to last change                              |
| `g;` / `g,`| older / newer change position                  |
| `ma` / `` `a `` | set mark `a` / jump to mark `a` (`A-Z` = across files) |

## Code navigation (LSP)

LSP = Language Server Protocol. A language server knows your code.

| Keys      | Action                                    |
| --------- | ----------------------------------------- |
| `grd`     | go to definition (Telescope)              |
| `gd`      | go to local definition + highlight word; then `n` / `N` jump to next / previous use |
| `grD`     | go to declaration                         |
| `grr`     | find references                           |
| `gri`     | go to implementation                      |
| `grt`     | go to type definition                     |
| `gO`      | symbols in this file                      |
| `gW`      | symbols in whole workspace                |
| `K`       | show documentation under cursor           |
| `grn`     | rename symbol                             |
| `gra`     | code action                               |
| `v` select + `gra` | extract selection to variable ("Extract to constant") |
| `]d` / `[d` | next / previous diagnostic              |
| `Ctrl-w d`| show full diagnostic in popup (press again to enter it) |
| `Space q` | diagnostics into location list            |
| `Space sd`| search diagnostics                        |
| `Space th`| toggle inlay hints                        |

## Find files and text (Telescope)

| Keys            | Action                               |
| --------------- | ------------------------------------ |
| `Space sf`      | find files                           |
| `Space sg`      | grep in project (with arguments)     |
| `Space sw`      | grep word under cursor / selection   |
| `Space s/`      | grep in open files                   |
| `Space s.`      | recent files                         |
| `Space Space`   | open buffers                         |
| `Space sr`      | resume last search                   |
| `Space sk`      | search keymaps                       |
| `Space sh`      | search help                          |
| `Space sn`      | search Neovim config files           |

Inside Telescope: `Ctrl-n` / `Ctrl-p` move, `Ctrl-q` send to quickfix,
`Ctrl-x` / `Ctrl-v` open in horizontal / vertical split.

## Quickfix list

| Keys              | Action                       |
| ----------------- | ---------------------------- |
| `:copen`          | open quickfix list           |
| `]q` / `[q`       | next / previous entry        |
| `:cclose`         | close quickfix list          |

## Windows and splits

| Keys               | Action                            |
| ------------------ | --------------------------------- |
| `Ctrl-h j k l`     | move to left / down / up / right split |
| `Ctrl-w v` / `Ctrl-w s` | vertical / horizontal split  |
| `Ctrl-w q`         | close split                       |
| `Ctrl-w =`         | make splits equal size            |
| `:only`            | close all other splits            |

## File tree (Neo-tree)

| Keys       | Action                          |
| ---------- | ------------------------------- |
| `Space e`  | reveal current file in tree     |
| `a` / `A`  | add file / directory            |
| `Y`        | copy full path                  |
| `q`        | close tree                      |

## Git hunks

| Keys        | Action                     |
| ----------- | -------------------------- |
| `]c` / `[c` | next / previous change     |
| `Space hp`  | preview hunk               |
| `Space hb`  | blame line                 |
| `Space tb`  | toggle line blame          |

## Copy paths

| Keys        | Action                                  |
| ----------- | --------------------------------------- |
| `Space yl`  | copy file path and line (visual: range) |
| `Space yh`  | copy diagnostic hint                    |
