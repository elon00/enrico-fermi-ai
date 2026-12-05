-- Grounded in enrico-fermi-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def enrico_fermi_aiUnitCostWei : Nat := 1
def enrico_fermi_aiMaxCap : Nat := 10000
def enrico_fermi_aiDecimals : Nat := 9
inductive EnricoFermiAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
