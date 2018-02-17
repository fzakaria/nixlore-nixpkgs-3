From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.15.post1 -> 1.0.0
Date: Sat, 17 Feb 2018 10:18:50 +0000
Message-ID: <35061.c366431518@nixpkgs.nixlore.dev>
In-Reply-To: <35061@nixpkgs.nixlore.dev>
References: <35061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35061#issuecomment-366431518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35061&attempt_id=cc9ef810-dcfc-4962-b2f4-a1cc9f5968f3)

Partial log (click to expand)
```
cannot build derivation '/nix/store/a09hqjglsfp0f8rgx1y9fd5lp8v6xf3k-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bjj327b3a4j4my8jzszlbiqlss3s0vrn-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/02r2dans72vq81hq35m8z10nig1rf9g9-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/j2hcyr7xngyppy7z3i6ywwn68xq6yh5q-nixos-system-bbmaster-18.03.git.fa46179.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ha2i0pyfnx885plybhvlz1c7v8vs45ja-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q96247hfbpadg4pqvn22lqhbxxkh9rcq-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i87v4isfrayg96gl5jm57kcpl2w0q5x8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4xgc2752r13d5a3xhipa7zkbav1nbvxk-nixos-test-driver-buildbot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fpgs5pvcddlfsfgiwr049ghckjza7qir-vm-test-run-buildbot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fpgs5pvcddlfsfgiwr049ghckjza7qir-vm-test-run-buildbot.drv' failed
```
