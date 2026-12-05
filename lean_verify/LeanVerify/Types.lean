-- Grounded in kalavirasat-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def kalavirasat_aiQuotaCap : Nat := 10000
def kalavirasat_aiEpochUnit : Nat := 100000
inductive KalavirasatAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
