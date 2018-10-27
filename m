From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Sat, 27 Oct 2018 03:37:33 +0000
Message-ID: <48901.c433587336@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-433587336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48901&attempt_id=7acbcc03-ad99-4ae6-919f-58901539f443)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/qzw3h16v2226wyc8sshfnqchqvbxzphm-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/96ycpgg2f0h8ajcpvl4v4s17xpkikad8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a8mqd90x4v1zy1rd2c97wmcm803nwjwm-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y4vp3xqip36sp3n9ni8h5fxvgg24knq5-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2lwh1lc791l2a666cgfyibp69p41lnlh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5vkcdvqij0vq0akrkbgiygjnzz2bzdxw-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q4mqyq89r7wllq7shylf7s4b9219dhsh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rbamj529pi5n12l150nnqg38hb6ls7dk-nixos-test-driver-opensmtpd.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/igjajhaymxg52vkjdzna1szpwrhdrwpl-vm-test-run-opensmtpd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/igjajhaymxg52vkjdzna1szpwrhdrwpl-vm-test-run-opensmtpd.drv' failed
```
