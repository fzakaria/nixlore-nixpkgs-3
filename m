From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 7.0.0 -> 7.1.1
Date: Sun, 14 Oct 2018 01:50:20 +0000
Message-ID: <48358.c429589523@nixpkgs.nixlore.dev>
In-Reply-To: <48358@nixpkgs.nixlore.dev>
References: <48358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48358#issuecomment-429589523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48358&attempt_id=158fef0a-7fad-48bd-9475-7e955be2b046)

Attempted: renpy

Partial log (click to expand)
```
shrinking /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/module/renpy/text/textsupport.so
shrinking /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/module/renpy/text/texwrap.so
shrinking /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/module/renpy/text/ftfont.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/bin
patching script interpreter paths in /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1
/nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/sphinx/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/renpy.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python2"
/nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1/share/renpy/atom/Atom.edit.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/0ysa1dyivy551h8rqdprk65f1kawirk1-renpy-7.1.1...
```
