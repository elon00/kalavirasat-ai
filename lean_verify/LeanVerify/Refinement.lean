import LeanVerify.Correctness
namespace LeanVerify
def kalavirasat_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (kalavirasat_aiExecute kalavirasat_aiInitNode 101 5 true).isSome = true := by decide
example : kalavirasat_aiExecute kalavirasat_aiInitNode 101 5 false = none := by decide
example : kalavirasat_aiExecute { kalavirasat_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
