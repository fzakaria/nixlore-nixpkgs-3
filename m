From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 21:14:18 +0000
Message-ID: <44841.c412666743@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412666743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44841&attempt_id=8e92f2a0-a519-4354-93d9-55a45fb3e799)

Attempted: hydra, nix1

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07
shrinking /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07/bin/hydra-eval-jobs
shrinking /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07/bin/hydra-evaluator
shrinking /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07
checking for references to /build in /nix/store/p17pxrinipf0p8znwm2l53h9hj909ssf-hydra-2018-08-07...
finalPhase
build time elapsed:  0m0.846s 0m0.902s 2m4.568s 0m12.588s
```
