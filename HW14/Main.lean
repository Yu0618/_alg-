
import LambdaCalc.Basic

open LambdaCalc

def main : IO Unit := do

  IO.println "=== Lambda Calculus in Lean 4 ==="

  IO.println s!"Identity term: {identity}"

  IO.println s!"Identity applied to y: {identityApplied}"

  IO.println s!"After one beta step: {evaluate 1 identityApplied}"

  IO.println s!"Constant term: {constant}"

  IO.println s!"Constant applied to y: {constantApplied}"

  IO.println s!"After one beta step: {evaluate 1 constantApplied}"
