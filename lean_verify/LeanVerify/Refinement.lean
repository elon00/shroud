import LeanVerify.Correctness
namespace LeanVerify
def shroudInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shroudMint shroudInit 2 (2 * shroudUnitCostWei)).isSome = true := by decide
example : shroudMint { shroudInit with locked := 2 } 1 shroudUnitCostWei = none := by decide
example : shroudAcceptOwner shroudInit 0 = none := by decide
end LeanVerify
