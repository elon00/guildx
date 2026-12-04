import LeanVerify.Correctness
namespace LeanVerify
def guildxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guildxMint guildxInit 2 (2 * guildxUnitCostWei)).isSome = true := by decide
example : guildxMint { guildxInit with locked := 2 } 1 guildxUnitCostWei = none := by decide
example : guildxAcceptOwner guildxInit 0 = none := by decide
end LeanVerify
