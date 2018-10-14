From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 7.0.0 -> 7.1.1
Date: Sun, 14 Oct 2018 01:48:27 +0000
Message-ID: <48358.c429589447@nixpkgs.nixlore.dev>
In-Reply-To: <48358@nixpkgs.nixlore.dev>
References: <48358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48358#issuecomment-429589447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48358&attempt_id=f1ed165c-6ad4-4185-9192-7205d6d6c438)

Attempted: renpy

Partial log (click to expand)
```
shrinking /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/module/renpy/display/accelerator.so
shrinking /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/module/_renpy.so
shrinking /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/module/_renpybidi.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/bin
patching script interpreter paths in /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1
/nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/renpy.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2"
/nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/atom/Atom.edit.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
/nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1/share/renpy/sphinx/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fyvjr9ngaz6hw0a19khg4yp1aic7938k-renpy-7.1.1...
```
