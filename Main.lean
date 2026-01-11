import «LeanSurvey»

def main : IO Unit := do
  let a := 48
  let b := 18
  IO.println s!"gcd({a}, {b}) = {gcd a b}"

  let x := 105
  let y := 45
  IO.println s!"gcd({x}, {y}) = {gcd x y}"

  let p := 17
  let q := 13
  IO.println s!"gcd({p}, {q}) = {gcd p q}"
