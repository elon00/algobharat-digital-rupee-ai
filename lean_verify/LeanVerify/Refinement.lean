import LeanVerify.Correctness
namespace LeanVerify
def algobharat_digital_rupee_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_digital_rupee_aiMint algobharat_digital_rupee_aiInit 2 (2 * algobharat_digital_rupee_aiUnitCostWei)).isSome = true := by decide
example : algobharat_digital_rupee_aiMint { algobharat_digital_rupee_aiInit with locked := 2 } 1 algobharat_digital_rupee_aiUnitCostWei = none := by decide
example : algobharat_digital_rupee_aiAcceptOwner algobharat_digital_rupee_aiInit 0 = none := by decide
end LeanVerify
