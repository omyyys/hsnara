if exists("b:current_syntax")
  finish
endif

syntax keyword NaraKeywords if then elif else while do func return struct include define declare let var end in
syntax match NaraStdOps /\v(^|[^A-Za-z0-9_])\zs(__syscall[1-6]__|print|swap|dup|drop|reach)\ze([^A-Za-z0-9_]|$)/
syntax match NaraTypeNames /\<\%(int64\|float64\|char\|ptr\|string\|bool\|any\)\ze\%([[:space:];:]\|$\)/
" Match named types even when their struct declarations are in another file.
syntax match NaraTypeNames #\S\@<!\%(\%(ptr@\)\+\|sizeof@\)[[:alpha:]_][[:alnum:]_&?!$()+/*-]*\ze\%([[:space:];:]\|$\)#

syntax match NaraCommentLine /;.*/

syntax region NaraStringLit start=/"/ skip=/\\./ end=/"/ contains=NaraEscapes
syntax region NaraCharLit   start=/'/ skip=/\\./ end=/'/ contains=NaraEscapes

syntax match NaraEscapes display contained /\\[ntrba0"']/

syntax match NaraNumber /\<-\=\d\+\(\.\d\+\)\?\>/

highlight default link NaraKeywords Keyword
highlight NaraStdOps guifg=#dccd79
highlight default link NaraCommentLine Comment
highlight default link NaraStringLit String
highlight default link NaraCharLit Character
highlight default link NaraEscapes SpecialChar
highlight default link NaraNumber Number
highlight NaraTypeNames guifg=#36bcb0

let b:current_syntax = "nara"
