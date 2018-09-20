From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.30 -> 0.31
Date: Thu, 20 Sep 2018 15:22:32 +0000
Message-ID: <46993.c423224789@nixpkgs.nixlore.dev>
In-Reply-To: <46993@nixpkgs.nixlore.dev>
References: <46993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46993#issuecomment-423224789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46993&attempt_id=7d5dd0a0-b79b-4aa1-b4ac-46ca07490677)

Attempted: ncmpc

Partial log (click to expand)
```
Running custom install script '/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3.6m /nix/store/rr64y8pqq6xgxhv2g8xwzxfpd9zy06i6-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=ncmpc'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31
shrinking /nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31/bin/ncmpc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31/bin
patching script interpreter paths in /nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31
checking for references to /build in /nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31...
/nix/store/pd6s42s0p0s825cqab67h3k4fj3r7jwp-ncmpc-0.31
```
