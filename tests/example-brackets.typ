#import "../src/lib.typ": colorize-equation

#set page(width: 18cm, height: auto, margin: 1cm)
#set text(size: 16pt)

#let colors = (red, green, blue, orange)
#let show-equation(body) = colorize-equation(body, bracket-colors: colors)
#let braket(x) = $lr(chevron.l #x chevron.r)$

Inline: #show-equation($x + (y + (z))$).
#show-equation($ x + y $)
#show-equation($ () $)
#show-equation($ (x) $)
#show-equation($ (((x))) $)
#show-equation($ (((((x))))) $)
#show-equation($ (a) + (b) + ((c)) $)
#show-equation($ [((x))] + {((y))} $)
#show-equation($ frac((a + (b)), ((c + (d)))) $)
#show-equation($ root((n + (1)), ((x + (y)))) $)
#show-equation($ cases((a + (b)), ((c)) + (d)) $)
#show-equation($ mat((a), ((b)); (((c))), (d)) $)
#show-equation($ vec((a), ((b)), (((c)))) $)
#show-equation($ accent((a + (b)), arrow) $)
#show-equation($ x_((a))^((b)) $)
#show-equation($ binom((n), ((k))) $)
#show-equation($ cancel((a + (b))) $)
#show-equation($ underbrace((a + (b)), (c + (d))) $)
#colorize-equation($ ((((x)))) $, bracket-colors: (purple, orange))
#show-equation($ (braket((a + (b)))) $)
#show-equation($ [exp(-i(x))] $)
#show-equation(
  $
    Gamma(tau) = braket(U(t) U(t - tau)^*) \
    = 1/4 braket(
      lr(
        [
          exp(-i(overline(omega) + (Delta omega)/2)t)
          + exp(-i(overline(omega) - (Delta omega)/2)t)
        ]
      ) \
      lr(
        [
          exp(i(overline(omega) + (Delta omega)/2)(t - tau))
          + exp(i(overline(omega) - (Delta omega)/2)(t - tau))
        ]
      )
    ) \
    = cos((Delta omega tau)/2) (exp(-i overline(omega) tau))/2
  $,
)
