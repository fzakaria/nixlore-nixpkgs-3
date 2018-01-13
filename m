From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Disable cdvecfill test to fix build on older processors
Date: Sat, 13 Jan 2018 13:35:50 +0000
Message-ID: <33830.r88657573@nixpkgs.nixlore.dev>
In-Reply-To: <33830@nixpkgs.nixlore.dev>
References: <33830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33830#pullrequestreview-88657573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
7: [ 73%] Generating std/algorithm/iteration-unittest-debug.o
7: [ 73%] Generating std/algorithm/mutation-unittest-debug.o
7: [ 73%] Generating std/algorithm/package-unittest-debug.o
7: [ 73%] Generating std/algorithm/searching-unittest-debug.o
building of ‘/nix/store/dqfaklxzvnc0gcq5ibdff620vgjln6qj-ldcUnittests-0.17.5.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/gl5h41acfdq2wzkaakpn21rh0nfjs0xk-ldc-0.17.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8swcvmrdc1rcssblfnxbdi8v535qlcy9-ldcBuild-1.7.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hfisn18qgib5bzjpvc0lhw50rfg1grlv-ldcUnittests-1.7.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/42d26j9xlckmfwhcgbccqq2blf6xcfjy-ldc-1.7.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/42d26j9xlckmfwhcgbccqq2blf6xcfjy-ldc-1.7.0.drv’ failed
```
