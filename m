From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Fri, 05 Oct 2018 21:42:10 +0000
Message-ID: <47933.c427506895@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-427506895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=c62eeecb-297a-4be2-b944-f3e956a7c0f3)

Attempted: tests.vault

Partial log (click to expand)
```
cannot build derivation '/nix/store/fsz0qgw07mc3dv2s0sxigz2pwk5d75mx-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls5k7r7kd5jjfylg4ahcwdlf1jwa8d59-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/j7y42gvkys67azhj5k5dy0nd53xq9061-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pinvwhwk3nax6zbxkscmyrzlaywc3m3i-nixos-system-machine-19.03.git.4dffd21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0r0l2nyd7xxz6fci1hfax85aykl69684-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/10sfq687mmhcirm0g44zn59z8w1fi8z0-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z54n2wiwfk8i70b7d8fgqdy0skani24y-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3npp9dzpb6c3rnbwd50kksf78my5s0b3-nixos-test-driver-vault.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w1xk2wv9phly2544g5my385jp6njjmj0-vm-test-run-vault.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w1xk2wv9phly2544g5my385jp6njjmj0-vm-test-run-vault.drv' failed
```
