if exists("b:current_syntax")
  finish
endif

" ----------------------------
" KEYWORDS
" ----------------------------
syntax keyword c4Keyword fn struct return if elif else while loop break continue foreign pub static naked as and case cast default const do defer enum extern for impl macro match module new not null or self sum switch union void variant with use not_null

" ----------------------------
" TYPES
" ----------------------------
syntax keyword c4Type bool char void i8 i16 i32 i64 u8 u16 u32 u64 f32 f64 str

" ----------------------------
" BOOLEANS
" ----------------------------
syntax keyword c4Boolean true false

" ----------------------------
" NUMBERS
" ----------------------------
syntax match c4Number /\v<(\d+|0x[0-9a-fA-F]+|0b[01]+|0o[0-7]+|\d+\.\d+)>/

" ----------------------------
" STRINGS
" ----------------------------
syntax region c4String start=/"/ skip=/\\"/ end=/"/
syntax region c4Char start=/'/ skip=/\\'/ end=/'/

" ----------------------------
" COMMENTS
" ----------------------------
syntax match c4Comment "//.*$"
syntax region c4Comment start=/\/\*/ end=/\*\//

" ----------------------------
" OPERATORS
" ----------------------------
syntax match c4Operator /[+\-*/%=!<>|&^~]\+/ containedin=ALLBUT,c4Comment,c4String,c4Char

" ----------------------------
" PUNCTUATION
" ----------------------------
syntax match c4Block /:/ containedin=ALLBUT,c4Comment,c4String,c4Char
syntax match c4Delimiter /[(),;\[\]]/ containedin=ALLBUT,c4Comment,c4String,c4Char
syntax match c4Accessor /\./ containedin=ALLBUT,c4Comment,c4String,c4Char

" ----------------------------
" FUNCTION NAMES
" ----------------------------
syntax match c4Function /\v<fn\s+\zs[a-zA-Z_][a-zA-Z0-9_]*/

" ----------------------------
" FIELD ACCESS
" ----------------------------
syntax match c4Property /\v\.\zs[a-zA-Z_][a-zA-Z0-9_]*/

" ----------------------------
" HIGHLIGHT LINKS
" ----------------------------
highlight link c4Keyword Keyword
highlight link c4Type Type
highlight link c4Boolean Boolean
highlight link c4Number Number
highlight link c4String String
highlight link c4Char Character
highlight link c4Comment Comment
highlight link c4Operator Operator

highlight link c4Block Delimiter
highlight link c4Delimiter Delimiter
highlight link c4Accessor Operator

highlight link c4Function Function
highlight link c4Property Identifier

let b:current_syntax = "c4"