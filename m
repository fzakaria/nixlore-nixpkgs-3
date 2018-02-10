From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Sat, 10 Feb 2018 16:50:58 +0000
Message-ID: <34791.c364670935@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#issuecomment-364670935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34791&attempt_id=c041e3be-2de4-4eeb-91ca-13ed3483c6b1)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/yvyzrr7alliivyy1shvlb3a1p1l9h8y5-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lbggcwgm9wqyr9yzdkp4ylnsc8sm0h12-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ihp2f95zwgshkz8f3jp32yqfljzgrbsk-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sb2l8xsvfish2n7j8bhkw76l6gr0qbpi-nixos-system-machine-18.03.git.69f14c0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fd4k0rp27qchfn5v96xii159i6fgprsi-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/shx2lrly2bjlyjpa8kr2hmqmlshbx4hw-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/lcnrdiqlzy1gc17qq32d1d6qwd7syvy3-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/6d7ci4kr2mvb70x89mc8q5wv5ys8adbl-nixos-test-driver-kernel-latest.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c89yxzn26df9c7mp7jj8y5hqhbzgym9m-vm-test-run-kernel-latest.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c89yxzn26df9c7mp7jj8y5hqhbzgym9m-vm-test-run-kernel-latest.drv’ failed
```
