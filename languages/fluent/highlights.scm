["=" "->" "."] @punctuation.delimiter.ftl
["[" "]" "{" "}" "(" ")"] @punctuation.bracket

(comment) @comment

; entries

(entry
    id: (identifier) @tag.message) @primary

((entry
    id: (identifier) @tag.term) @primary
 (#match? @tag.term "^-.*$"))

(attribute
    id: (identifier) @attribute)

; text
(text) @text.literal

; expressions

(variable) @variable
(lit_number) @number
(lit_string) @string
(escape) @string.escape

; expressions - references

(reference
    id: (identifier) @variable
    attribute: (identifier)? @attribute
    !arguments)

; expressions - calls

(reference
    id: (identifier) @function
    !attribute
    arguments: (_))
(reference
    id: (identifier) @tag
    attribute: (identifier) @attribute
    arguments: (_))
((reference
    id: (identifier) @function.builtin
    arguments: (_))
 (#match? @function.builtin "^(DATETIME|NUMBER)$"))
(named_argument
    name: (identifier) @variable.parameter)

; expressions - select

(variant
    default: (default)? @keyword
    key: (_) @variant)
