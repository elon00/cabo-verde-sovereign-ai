import LeanVerify.Correctness
namespace LeanVerify
def cabo_verde_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (cabo_verde_sovereign_aiExecute cabo_verde_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : cabo_verde_sovereign_aiExecute cabo_verde_sovereign_aiInitNode 101 5 false = none := by decide
example : cabo_verde_sovereign_aiExecute { cabo_verde_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
