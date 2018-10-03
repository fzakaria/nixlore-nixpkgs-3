From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: 2.4.0 -> 2.5.0
Date: Wed, 03 Oct 2018 09:31:01 +0000
Message-ID: <47727.c426571045@nixpkgs.nixlore.dev>
In-Reply-To: <47727@nixpkgs.nixlore.dev>
References: <47727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47727#issuecomment-426571045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47727&attempt_id=3550d89f-4b3b-4e87-8c9b-556ce08d0c25)

Attempted: softhsm

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-softhsm-2.5.0.drv-0/softhsm-2.5.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Leaving directory '/private/tmp/nix-build-softhsm-2.5.0.drv-0/softhsm-2.5.0'
make[1]: Leaving directory '/private/tmp/nix-build-softhsm-2.5.0.drv-0/softhsm-2.5.0'
post-installation fixup
gzipping man pages under /nix/store/zx2zjgdqbhai55zb36bl4m1q2gsh0gx3-softhsm-2.5.0/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx2zjgdqbhai55zb36bl4m1q2gsh0gx3-softhsm-2.5.0/lib  /nix/store/zx2zjgdqbhai55zb36bl4m1q2gsh0gx3-softhsm-2.5.0/bin
patching script interpreter paths in /nix/store/zx2zjgdqbhai55zb36bl4m1q2gsh0gx3-softhsm-2.5.0
/nix/store/zx2zjgdqbhai55zb36bl4m1q2gsh0gx3-softhsm-2.5.0
```
