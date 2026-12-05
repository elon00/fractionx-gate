import LeanVerify.Correctness
namespace LeanVerify
def fractionx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fractionx_gateMint fractionx_gateInit 2 (2 * fractionx_gateUnitCostWei)).isSome = true := by decide
example : fractionx_gateMint { fractionx_gateInit with locked := 2 } 1 fractionx_gateUnitCostWei = none := by decide
example : fractionx_gateAcceptOwner fractionx_gateInit 0 = none := by decide
end LeanVerify
