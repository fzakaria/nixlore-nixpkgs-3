From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.2 -> 6.99.14.3
Date: Fri, 20 Apr 2018 06:34:16 +0000
Message-ID: <39191.c382994444@nixpkgs.nixlore.dev>
In-Reply-To: <39191@nixpkgs.nixlore.dev>
References: <39191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39191#issuecomment-382994444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39191&attempt_id=db7721df-06d4-4109-a1c3-29a04ff8684b)

Attempted: renpy

Partial log (click to expand)
```
shrinking /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/module/renpy/text/ftfont.so
shrinking /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/module/renpy/text/textsupport.so
shrinking /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/module/renpy/audio/renpysound.so
shrinking /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/module/_renpy.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/bin
patching script interpreter paths in /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3
/nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/renpy.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
/nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3/share/renpy/sphinx/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c2qf3r4livxxqcj4jmdjdy13asvwpsz6-renpy-6.99.14.3...
```
