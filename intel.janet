# Pure-Janet JetBrains-style language intelligence for perl.

(def- perl-keywords ["my" "our" "local" "sub" "package" "use" "require" "if" "elsif" "else" "unless" "while" "until" "for" "foreach" "do" "last" "next" "redo" "return" "die" "warn" "print" "say" "eval" "strict" "warnings"])
(def- perl-stdlib ["chomp" "split" "join" "push" "pop" "shift" "unshift" "map" "grep" "keys" "values" "defined" "ref"])
(def- perl-symbol-rules [["sub " "function"] ["package " "module"]])
(def- perl-import-prefixes ["use " "require "])

(lang-intel/define "perl"
  {:keywords perl-keywords
    :completions (janet-intel/context-completions "perl" perl-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "perl" buf path text perl-symbol-rules perl-import-prefixes))
    :hover (janet-intel/hover-with-ast "perl")
    :inspections [(janet-intel/todo-inspection "perl")
                  (janet-intel/trailing-ws-inspection "perl")]
    :intentions [(janet-intel/flip-eq-intention "perl")
                 (janet-intel/doc-comment-intention "perl" "#")]})
