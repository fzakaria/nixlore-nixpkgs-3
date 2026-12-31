From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 12.2 -> 12.3
Date: Thu, 31 Dec 2026 18:03:10 +0000
Message-ID: <609776.c8261707574@nixpkgs.nixlore.dev>
In-Reply-To: <609776@nixpkgs.nixlore.dev>
References: <609776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609776#issuecomment-8261707574
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609776`
Commit: `d5d096c704a2504c641f727af74554f5621f0220`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python315Packages.amaranth-boards
- python315Packages.edalize
- python315Packages.amaranth
- python315Packages.luna-soc
- python315Packages.yosys
- python315Packages.luna-usb
- python315Packages.amaranth-soc

  ✅ 18 packages built:

- fusesoc
- python314Packages.amaranth-soc
- mcy
- python314Packages.amaranth
- sby
- silice
- yosys (python314Packages.yosys)
- yosys-ghdl
- python314Packages.luna-usb
- sv-lang
- python314Packages.luna-soc
- python314Packages.amaranth-boards
- python314Packages.edalize
- cynthion (python314Packages.cynthion)
- glasgow
- openroad
- librelane
- yosys-bluespec

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- python315Packages.amaranth-soc
- python315Packages.luna-usb
- python315Packages.yosys
- python315Packages.amaranth-boards
- python315Packages.amaranth
- python315Packages.luna-soc
- python315Packages.edalize

  ✅ 18 packages built:

- fusesoc
- mcy
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- sby
- silice
- sv-lang
- yosys-ghdl
- python314Packages.amaranth
- glasgow
- python314Packages.edalize
- cynthion (python314Packages.cynthion)
- openroad
- librelane
- yosys-bluespec

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- python315Packages.amaranth
- python315Packages.amaranth-boards
- python315Packages.amaranth-soc
- python315Packages.edalize
- python315Packages.luna-soc
- python315Packages.luna-usb
- python315Packages.yosys
- glasgow
- cynthion (python314Packages.cynthion)

  ✅ 16 packages built:

- fusesoc
- python314Packages.amaranth-soc
- python314Packages.amaranth-boards
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- mcy
- yosys-ghdl
- python314Packages.amaranth
- python314Packages.edalize
- librelane
- openroad
- yosys-bluespec

---

python315Packages.yosys
<pre>169/181 Test #171: FindComplementaryPatternVarTest.ComplementarySingleVar ............................................................   Passed    0.01 sec
170/181 Test #176: FindComplementaryPatternVarTest.ThreeVarsAllSame ..................................................................   Passed    0.01 sec
171/181 Test #180: FindComplementaryPatternVarTest.WireOffsetDistinction .............................................................   Passed    0.01 sec
172/181 Test #181: TechmapLibparseTest.LibertyExpressionSpace ........................................................................   Passed    0.01 sec
173/181 Test #174: FindComplementaryPatternVarTest.TwoVarsBothComplementary ..........................................................   Passed    0.01 sec
174/181 Test  #97: SigBitPerf.hash_and_sigmap_stress .................................................................................   Passed    0.05 sec
175/181 Test  #15: FlattenPerf.deep_hierarchy_stress .................................................................................   Passed    0.11 sec
176/181 Test #144: TwineSortTest.BenchmarkSort .......................................................................................   Passed    0.09 sec
177/181 Test  #17: PoolHashTest.collisions ...........................................................................................   Passed    0.25 sec
178/181 Test  #81: KernelRtlilTest.ConstResizeWidthLimit .............................................................................   Passed    0.38 sec
179/181 Test  #18: PoolHashTest.subset_collisions ....................................................................................   Passed    0.67 sec
180/181 Test  #82: KernelRtlilTest.ConstFromLongLongWidthLimit .......................................................................   Passed    0.75 sec
181/181 Test  #83: KernelRtlilTest.ConstFromStateWidthLimit ..........................................................................   Passed    0.78 sec

100% tests passed out of 181

Total Test time (real) =   0.81 sec
FAILED: [code=2] CMakeFiles/test-vanilla /build/source/build/CMakeFiles/test-vanilla
cd /build/source/tests &amp;&amp; /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DGENERATOR=Ninja -P /build/source/cmake/WarnNoJobserver.cmake &amp;&amp; make vanilla-test BUILD_DIR=/build/source/build PROGRAM_PREFIX= ABC=/build/source/build/yosys-abc YOSYS=/build/source/build/yosys YOSYS_CONFIG=/build/source/build/yosys-config YOSYS_FILTERLIB=/build/source/build/yosys-filterlib YOSYS_SMTBMC=/build/source/build/yosys-smtbmc YOSYS_WITNESS=/build/source/build/yosys-witness ENABLE_FUNCTIONAL_TESTS=0
ninja: build stopped: subcommand failed.</pre>

---

python315Packages.yosys
<pre>169/181 Test #172: FindComplementaryPatternVarTest.MissingKeyInRight .................................................................   Passed    0.02 sec
170/181 Test #177: FindComplementaryPatternVarTest.PracticalPatternSimplification ....................................................   Passed    0.01 sec
171/181 Test #174: FindComplementaryPatternVarTest.TwoVarsBothComplementary ..........................................................   Passed    0.02 sec
172/181 Test #179: FindComplementaryPatternVarTest.AsymmetricPatterns ................................................................   Passed    0.01 sec
173/181 Test #175: FindComplementaryPatternVarTest.LeftSubsetOfRight .................................................................   Passed    0.02 sec
174/181 Test  #17: PoolHashTest.collisions ...........................................................................................   Passed    0.22 sec
175/181 Test #178: FindComplementaryPatternVarTest.MuxTreeClockEnableDetection .......................................................   Passed    0.02 sec
176/181 Test #181: TechmapLibparseTest.LibertyExpressionSpace ........................................................................   Passed    0.02 sec
177/181 Test #180: FindComplementaryPatternVarTest.WireOffsetDistinction .............................................................   Passed    0.02 sec
178/181 Test #144: TwineSortTest.BenchmarkSort .......................................................................................   Passed    0.11 sec
179/181 Test  #18: PoolHashTest.subset_collisions ....................................................................................   Passed    0.51 sec
180/181 Test  #82: KernelRtlilTest.ConstFromLongLongWidthLimit .......................................................................   Passed    1.81 sec
181/181 Test  #83: KernelRtlilTest.ConstFromStateWidthLimit ..........................................................................   Passed    1.81 sec

100% tests passed out of 181

Total Test time (real) =   1.90 sec
FAILED: [code=2] CMakeFiles/test-vanilla /build/source/build/CMakeFiles/test-vanilla
cd /build/source/tests &amp;&amp; /nix/store/kfkc4zgb7ww615c5kgpx3bybxbp8ar9c-cmake-4.5.1/bin/cmake -DGENERATOR=Ninja -P /build/source/cmake/WarnNoJobserver.cmake &amp;&amp; make vanilla-test BUILD_DIR=/build/source/build PROGRAM_PREFIX= ABC=/build/source/build/yosys-abc YOSYS=/build/source/build/yosys YOSYS_CONFIG=/build/source/build/yosys-config YOSYS_FILTERLIB=/build/source/build/yosys-filterlib YOSYS_SMTBMC=/build/source/build/yosys-smtbmc YOSYS_WITNESS=/build/source/build/yosys-witness ENABLE_FUNCTIONAL_TESTS=0
ninja: build stopped: subcommand failed.</pre>

---

python315Packages.yosys
<pre>        Start 177: FindComplementaryPatternVarTest.PracticalPatternSimplification
174/181 Test #177: FindComplementaryPatternVarTest.PracticalPatternSimplification ....................................................   Passed    0.01 sec
        Start 178: FindComplementaryPatternVarTest.MuxTreeClockEnableDetection
175/181 Test #176: FindComplementaryPatternVarTest.ThreeVarsAllSame ..................................................................   Passed    0.01 sec
        Start 179: FindComplementaryPatternVarTest.AsymmetricPatterns
176/181 Test  #83: KernelRtlilTest.ConstFromStateWidthLimit ..........................................................................   Passed    0.80 sec
        Start 180: FindComplementaryPatternVarTest.WireOffsetDistinction
177/181 Test #179: FindComplementaryPatternVarTest.AsymmetricPatterns ................................................................   Passed    0.01 sec
        Start 181: TechmapLibparseTest.LibertyExpressionSpace
178/181 Test #178: FindComplementaryPatternVarTest.MuxTreeClockEnableDetection .......................................................   Passed    0.01 sec
179/181 Test #180: FindComplementaryPatternVarTest.WireOffsetDistinction .............................................................   Passed    0.01 sec
180/181 Test #181: TechmapLibparseTest.LibertyExpressionSpace ........................................................................   Passed    0.01 sec
181/181 Test  #82: KernelRtlilTest.ConstFromLongLongWidthLimit .......................................................................   Passed    0.88 sec

100% tests passed out of 181

Total Test time (real) =   1.29 sec
FAILED: [code=2] CMakeFiles/test-vanilla /nix/var/nix/builds/nix-39847-1092125774/source/build/CMakeFiles/test-vanilla
cd /nix/var/nix/builds/nix-39847-1092125774/source/tests &amp;&amp; /nix/store/70zbadh4i500j1fwh0rjjbnlgmrbhnhf-cmake-4.5.1/bin/cmake -DGENERATOR=Ninja -P /nix/var/nix/builds/nix-39847-1092125774/source/cmake/WarnNoJobserver.cmake &amp;&amp; make vanilla-test BUILD_DIR=/nix/var/nix/builds/nix-39847-1092125774/source/build PROGRAM_PREFIX= ABC=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys-abc YOSYS=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys YOSYS_CONFIG=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys-config YOSYS_FILTERLIB=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys-filterlib YOSYS_SMTBMC=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys-smtbmc YOSYS_WITNESS=/nix/var/nix/builds/nix-39847-1092125774/source/build/yosys-witness ENABLE_FUNCTIONAL_TESTS=0
ninja: build stopped: subcommand failed.</pre>
