From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.3.0 -> 0.3.1
Date: Tue, 25 Sep 2018 15:55:48 +0000
Message-ID: <47343.c424400544@nixpkgs.nixlore.dev>
In-Reply-To: <47343@nixpkgs.nixlore.dev>
References: <47343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47343#issuecomment-424400544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47343&attempt_id=b94d5c7c-8d17-47de-a4e0-f56b3db42692)

Attempted: cargo-edit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1
shrinking /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1/bin/cargo-add
shrinking /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1/bin/cargo-rm
shrinking /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1/bin/cargo-upgrade
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1/bin
patching script interpreter paths in /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1
checking for references to /build in /nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1...
/nix/store/vga9kfy2a3h6hg4333q016ffq447g5ni-cargo-edit-0.3.1
```
