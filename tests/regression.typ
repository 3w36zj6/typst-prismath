#import "../src/lib.typ": colorize-equation, show-colorized-equation
#let braket(x) = $lr(chevron.l #x chevron.r)$
#let nested = $braket((a + (b)))$
#let plain = $lr(chevron.l (a + (b)) chevron.r)$
#assert.eq(colorize-equation(nested).body.body, colorize-equation(plain).body)
#let once = show-colorized-equation(nested)
#assert.eq(show-colorized-equation(once), once)
#show math.equation: it => show-colorized-equation(it)
$braket((a + (b)))$
#colorize-equation($braket((a + (b)))$)
