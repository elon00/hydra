import LeanVerify.Correctness
namespace LeanVerify
def hydraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydraMint hydraInit 2 (2 * hydraUnitCostWei)).isSome = true := by decide
example : hydraMint { hydraInit with locked := 2 } 1 hydraUnitCostWei = none := by decide
example : hydraAcceptOwner hydraInit 0 = none := by decide
end LeanVerify
