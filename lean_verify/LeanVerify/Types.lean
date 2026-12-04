-- Grounded in speakx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def speakxUnitCostWei : Nat := 1
def speakxMaxCap : Nat := 10000
def speakxDecimals : Nat := 9
inductive SpeakxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
