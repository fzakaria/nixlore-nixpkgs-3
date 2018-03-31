From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14 -> 6.99.14.2
Date: Sat, 31 Mar 2018 00:01:53 +0000
Message-ID: <38155.c377649086@nixpkgs.nixlore.dev>
In-Reply-To: <38155@nixpkgs.nixlore.dev>
References: <38155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38155#issuecomment-377649086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38155&attempt_id=1f45c65a-9be5-4a92-b400-ce6132f0aabe)

Attempted: renpy

Partial log (click to expand)
```
shrinking /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/module/renpy/gl/glrtt_fbo.so
shrinking /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/module/renpy/text/textsupport.so
shrinking /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/module/renpy/text/texwrap.so
shrinking /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/module/renpy/text/ftfont.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/bin
patching script interpreter paths in /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2
/nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/sphinx/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2/share/renpy/renpy.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python2"
checking for references to /build in /nix/store/49pnwi1yylpaqzv023lxpxvhfzd0zfiq-renpy-6.99.14.2...
```
