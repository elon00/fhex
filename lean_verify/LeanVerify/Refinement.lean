import LeanVerify.Correctness
namespace LeanVerify
def fhexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhexMint fhexInit 2 (2 * fhexUnitCostWei)).isSome = true := by decide
example : fhexMint { fhexInit with locked := 2 } 1 fhexUnitCostWei = none := by decide
example : fhexAcceptOwner fhexInit 0 = none := by decide
end LeanVerify
