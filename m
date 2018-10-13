From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Sat, 13 Oct 2018 03:01:17 +0000
Message-ID: <48129.c429505902@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-429505902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=d216401f-9d03-487f-9297-63f4221c75d5)

Attempted: gpgme

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/pxd96yan7kpdgl52y05wy0irxd0kj6zx-gpgme-1.12.0/lib': Directory not empty
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxd96yan7kpdgl52y05wy0irxd0kj6zx-gpgme-1.12.0/lib
patching script interpreter paths in /nix/store/pxd96yan7kpdgl52y05wy0irxd0kj6zx-gpgme-1.12.0
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2hrizh8613lm8x51bh185q7szdqdc0k-gpgme-1.12.0-dev/lib  /nix/store/y2hrizh8613lm8x51bh185q7szdqdc0k-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/y2hrizh8613lm8x51bh185q7szdqdc0k-gpgme-1.12.0-dev
/nix/store/y2hrizh8613lm8x51bh185q7szdqdc0k-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6k8gc4dyfswswgh6r5kr6nhbflm405v0-gpgme-1.12.0-info
```
