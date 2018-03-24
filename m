From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sat, 24 Mar 2018 19:42:32 +0000
Message-ID: <30429.c375919481@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-375919481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=24ab7340-37d7-49f1-a124-9861d3f7bd64)

Attempted: alot, gpgme

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7/lib  /nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7/bin
patching script interpreter paths in /nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7
checking for references to /tmp/nix-build-python2.7-alot-0.7.drv-0 in /nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7...
wrapping `/nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7/bin/alot'...
/nix/store/7v8nzwm05jb708ws1yh7dy0icv94n81h-python2.7-alot-0.7
/nix/store/917ir2mcsdvi45gnlyv153ngvmnl59lq-gpgme-1.10.0
```
