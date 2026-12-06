-- Grounded in protestant-churches-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def protestant_churches_aiUnitCostWei : Nat := 1
def protestant_churches_aiMaxCap : Nat := 10000
def protestant_churches_aiDecimals : Nat := 9
inductive ProtestantChurchesAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
