% Numeric bibliography in citation order. Titles link to their sources.
ENTRY { author title journal institution year volume number pages note url } {} {}
INTEGERS { person people }
FUNCTION {begin.bibliography}
{ "\begin{thebibliography}{99}\setlength{\itemsep}{1pt}\setlength{\parsep}{0pt}" write$ newline$ }
FUNCTION {print.authors}
{ author empty$ 'skip$
    { #1 'person :=
      author num.names$ 'people :=
      { people #1 + person > }
      { person #1 > { ", " write$ } 'skip$ if$
        author person "{ll}" format.name$ "others" =
          { "et al" write$ }
          { author person "{ff~}{vv~}{ll}" format.name$ write$ } if$
        person #1 + 'person := }
      while$
      ". " write$ }
  if$ }
FUNCTION {print.entry}
{ "\bibitem{" cite$ * "}" * write$ newline$
  print.authors
  url empty$ { title write$ }
    { "\href{" url * "}{" * title * "}" * write$ } if$
  ". " write$
  journal empty$ 'skip$
    { journal write$
      volume empty$ 'skip$ { ", " volume * write$ } if$
      number empty$ 'skip$ { "(" number * ")" * write$ } if$
      ". " write$ } if$
  year empty$ 'skip$ { year write$ ". " write$ } if$
  note empty$ 'skip$ { note write$ "." write$ } if$
  newline$ }
FUNCTION {end.bibliography}
{ "\end{thebibliography}" write$ newline$ }
FUNCTION {article} {print.entry}
FUNCTION {techreport} {print.entry}
FUNCTION {misc} {print.entry}
FUNCTION {default.type} {print.entry}
READ
EXECUTE {begin.bibliography}
ITERATE {call.type$}
EXECUTE {end.bibliography}
