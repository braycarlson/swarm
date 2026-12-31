# Search

This page describes the query syntax of the search field. The explorer displays the files that match the query:

```
ext:rs path:src
```

This query matches the Rust files in the `src` directory. A file must match all of the filters. A filter can have several values, which are separated by commas, such as `ext:rs,toml`. The search is not case-sensitive.

| Filter | Shorthand | Description | Example |
|---|---|---|---|
| `term` | | Files whose path contains the term. | `utils` |
| `"name"` | | Files with this exact name. | `"Cargo.toml"` |
| `ext` | `e` | Files with this extension. | `ext:rs,toml` |
| `name` | `n` | Files whose name contains the text. | `name:mod,lib` |
| `path` | `p` | Files whose path contains the text. | `path:src/app` |
| `content` | `c` | Files that contain the text. | `content:TODO` |
| `symbol` | `sym` | Files that define a function, class or constant whose name contains the text. | `symbol:parse` |
| `git` | `g` | Files with this [Git status](#git-status). | `git:m,u` |
| `type` | `t` | Files (`file`) or directories (`dir`). | `type:dir` |
| `depth` | `d` | The maximum depth of the directories to search. | `depth:2` |
| `size` | `s` | Files of this size. The units are `b`, `kb`, `mb` and `gb`. | `size:>1kb` |
| `lines` | `l` | Files with this number of lines. | `lines:100-500` |
| `recent` | `r` | Files that were modified within this period. The units are `m`, `h`, `d` and `w`. | `recent:1d` |

The `size` and `lines` filters accept a number, a range or a comparison with `>`, `>=`, `<` or `<=`.

The `symbol` filter supports CSS, JavaScript, Python, Rust, TypeScript and Zig.

## Exclude Files

To exclude files, add `-` before a term or before the `ext`, `name`, `path` or `git` filter:

```
ext:rs -path:target -test
```

This query matches the Rust files whose path does not contain `target` or `test`. The other filters cannot be negated.

## Git Status

| Value | Shorthand | Description |
|---|---|---|
| `added` | `a` | New files that are staged. |
| `changed` | `c` | Modified files, staged or not staged. |
| `conflicted` | `x` | Files with a merge conflict. |
| `modified` | `m` | Modified files that are not staged. |
| `staged` | `s` | Modified files that are staged. |
| `untracked` | `u` | New files that are not tracked. |

## Output

A command in the search field changes the format of the copied text:

| Command | Shorthand | Description |
|---|---|---|
| `--diff` | `--d` | The original and the modified version of changed files are included. |
| `--json` | | The files are copied as JSON. |
| `--markdown` | `--md` | The files are copied as Markdown. |
| `--plain` | `--text` | The files are copied as plain text. |
| `--xml` | | The files are copied as XML. |

A command can be combined with filters. For example, `--diff git:m` includes both versions of the modified files.
