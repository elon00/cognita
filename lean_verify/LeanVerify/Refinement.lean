import LeanVerify.Correctness
namespace LeanVerify
def cognitaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cognitaMint cognitaInit 2 (2 * cognitaUnitCostWei)).isSome = true := by decide
example : cognitaMint { cognitaInit with locked := 2 } 1 cognitaUnitCostWei = none := by decide
example : cognitaAcceptOwner cognitaInit 0 = none := by decide
end LeanVerify
