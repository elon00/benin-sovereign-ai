import LeanVerify.Invariants
namespace LeanVerify
theorem benin_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : benin_sovereign_aiExecute st n c sig = none := by
  simp [benin_sovereign_aiExecute, hP]

theorem benin_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    benin_sovereign_aiExecute st n c false = none := by
  simp [benin_sovereign_aiExecute]

theorem benin_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : benin_sovereign_aiExecute st n c sig = none := by
  unfold benin_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
