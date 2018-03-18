From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Sun, 18 Mar 2018 21:52:26 +0000
Message-ID: <37337.c374053182@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-374053182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=46e9e1bb-dddc-4e6f-bb7d-987563847310)

Attempted: ceph, dvdisaster, nethack, pharo, pond, robo3t, stdenv

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ir1ldfznzf6q54py3p8c2bqbfbfzzcdp-pharo
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir1ldfznzf6q54py3p8c2bqbfbfzzcdp-pharo/bin
patching script interpreter paths in /nix/store/ir1ldfznzf6q54py3p8c2bqbfbfzzcdp-pharo
/nix/store/ir1ldfznzf6q54py3p8c2bqbfbfzzcdp-pharo/bin/pharo: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ir1ldfznzf6q54py3p8c2bqbfbfzzcdp-pharo...
```
