-- Grounded in guildx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guildxUnitCostWei : Nat := 1
def guildxMaxCap : Nat := 10000
def guildxDecimals : Nat := 9
inductive GuildxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
