import LeanVerify.Correctness
namespace LeanVerify
def cloakxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cloakxMint cloakxInit 2 (2 * cloakxUnitCostWei)).isSome = true := by decide
example : cloakxMint { cloakxInit with locked := 2 } 1 cloakxUnitCostWei = none := by decide
example : cloakxAcceptOwner cloakxInit 0 = none := by decide
end LeanVerify
