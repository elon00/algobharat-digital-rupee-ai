-- Grounded in algobharat-digital-rupee-ai (contracts/ABRUPEEProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_digital_rupee_aiUnitCostWei : Nat := 100000
def algobharat_digital_rupee_aiMaxCap : Nat := 10000
def algobharat_digital_rupee_aiDecimals : Nat := 9
inductive AlgobharatDigitalRupeeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
