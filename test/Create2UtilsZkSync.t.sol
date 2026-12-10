// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import 'forge-std/Test.sol';

import {Create2UtilsZkSync} from '../zksync/src/contracts/utils/ScriptUtilsZkSync.sol';

contract Create2UtilsZkSyncTest is Test {
  bytes32 public constant SALT = 'v1';

  function test_computeCreate2Address() public pure {
    address computed = Create2UtilsZkSync.computeCreate2Address(
      SALT,
      0x0100004b4c79095750cff648027e38c240d4e75f48528f2bb012dd44f48a71f0
    );

    assertEq(computed, 0x984ba446dC208D57096b589ff66a69148c742b65);
  }

  function test_computeCreate2Address_withArguments() public pure {
    address computed = Create2UtilsZkSync.computeCreate2Address(
      SALT,
      0x01000541c16774d4421e9e70aec759ac0ac293c1e2e967bb0a1c43b8f1b45b3b,
      abi.encode(
        0x6D41d1dc818112880b40e26BD6FD347E41008eDA,
        0x6D41d1dc818112880b40e26BD6FD347E41008eDA
      )
    );

    assertEq(computed, 0x419FFd4736671bbe1d9122d797345774Bd5db3b0);
  }
}
