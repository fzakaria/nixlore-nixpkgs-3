From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smem: 1.4 -> 1.5
Date: Sat, 10 Nov 2018 19:27:34 +0000
Message-ID: <50206.c437613440@nixpkgs.nixlore.dev>
In-Reply-To: <50206@nixpkgs.nixlore.dev>
References: <50206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50206#issuecomment-437613440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50206&attempt_id=ae783e3a-2c51-44ab-bf5a-f3cfdd4e4ab5)

Attempted: smem

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5
shrinking /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5/bin/smemcap
gzipping man pages under /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5/bin
patching script interpreter paths in /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5
/nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5/bin/smem: interpreter directive changed from "/usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5...
/nix/store/l8wx8jdvlwcrplxcjpxpzinzbz8820wn-smem-1.5
```
