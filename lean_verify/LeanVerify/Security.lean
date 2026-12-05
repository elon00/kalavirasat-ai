import LeanVerify.Invariants
namespace LeanVerify
theorem kalavirasat_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kalavirasat_aiExecute st n c sig = none := by
  simp [kalavirasat_aiExecute, hP]

theorem kalavirasat_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kalavirasat_aiExecute st n c false = none := by
  simp [kalavirasat_aiExecute]

theorem kalavirasat_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kalavirasat_aiExecute st n c sig = none := by
  unfold kalavirasat_aiExecute
  rw [hSeen]
  simp
end LeanVerify
