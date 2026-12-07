-- Grounded in cabo-verde-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def cabo_verde_sovereign_aiQuotaCap : Nat := 10000
def cabo_verde_sovereign_aiEpochUnit : Nat := 100000
inductive CaboVerdeSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
