From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: fix cross compilation
Date: Thu, 29 Nov 2018 11:02:45 +0000
Message-ID: <51204.c442793763@nixpkgs.nixlore.dev>
In-Reply-To: <51204@nixpkgs.nixlore.dev>
References: <51204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51204#issuecomment-442793763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51204&attempt_id=f2ff5a41-1cd0-40b5-be7a-8a05a88b7317)

Attempted: f2fs-tools, pkgsCross.aarch64-multiplatform.f2fs-tools

Partial log (click to expand)
```
cannot build derivation '/nix/store/h5yvnc79ya3x8dp34sq7csyid7ryial7-readline-6.3p08-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/55zlxaf8vwq1gcixvi5lrj2vmbl6s0k6-sqlite-3.25.3-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8ndrw4nmsi3lx12wrwnhinnycapmb0zy-swig-3.0.12-aarch64-unknown-linux-gnu.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/nhx4y3vny2l9ib7sl374bx8sxc9cjffh-linux-pam-1.3.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vqbccxsbsqnc17cn4qi87wbibbrslqar-python-2.7.15-aarch64-unknown-linux-gnu.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/rvblznizag6bqdqny1jra213iwl1vz21-libselinux-2.7-aarch64-unknown-linux-gnu.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rqlxwdv5dyhlmr9r2p76q50hlqx603ps-shadow-4.6-aarch64-unknown-linux-gnu.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/hbwwvqiqraiarfb9bb37myxx476zhwy9-util-linux-2.33-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3j20ksymj1mrbvvvjpbwbdlhw6a89gzx-f2fs-tools-1.11.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
error: build of '/nix/store/3j20ksymj1mrbvvvjpbwbdlhw6a89gzx-f2fs-tools-1.11.0-aarch64-unknown-linux-gnu.drv', '/nix/store/rnl6jschqf2wr1ab5mx7rjq1s4zl220w-f2fs-tools-1.11.0.drv' failed
```
