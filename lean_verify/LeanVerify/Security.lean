import LeanVerify.Invariants
namespace LeanVerify
theorem cabo_verde_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : cabo_verde_sovereign_aiExecute st n c sig = none := by
  simp [cabo_verde_sovereign_aiExecute, hP]

theorem cabo_verde_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    cabo_verde_sovereign_aiExecute st n c false = none := by
  simp [cabo_verde_sovereign_aiExecute]

theorem cabo_verde_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : cabo_verde_sovereign_aiExecute st n c sig = none := by
  unfold cabo_verde_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
