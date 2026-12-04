import LeanVerify.Invariants
namespace LeanVerify
theorem guildx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guildxMint st amt val = none := by
  simp [guildxMint, hLock]

theorem guildx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guildxUnitCostWei) : guildxMint st amt val = none := by
  unfold guildxMint
  simp [Nat.not_le_of_lt hUnder]

theorem guildx_zero_owner_rejected (st : ContractState) :
    guildxAcceptOwner st 0 = none := by
  simp [guildxAcceptOwner]
end LeanVerify
