From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: disable parallelBuilding to avoid non-deterministic failure
Date: Fri, 18 May 2018 14:03:55 +0000
Message-ID: <40717.c390217579@nixpkgs.nixlore.dev>
In-Reply-To: <40717@nixpkgs.nixlore.dev>
References: <40717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40717#issuecomment-390217579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40717&attempt_id=c13b34db-b829-41b4-92ad-65d9503aed36)

Attempted: inkscape

Partial log (click to expand)
```
gzipping man pages under /nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/bin
patching script interpreter paths in /nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3
/nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/share/inkscape/extensions/voronoi.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87ak8lm3vzc476vv8ljia13yczwp13mz-python-2.7.14-env/bin/python"
/nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/share/inkscape/extensions/voronoi2svg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87ak8lm3vzc476vv8ljia13yczwp13mz-python-2.7.14-env/bin/python"
/nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/share/inkscape/extensions/ungroup_deep.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87ak8lm3vzc476vv8ljia13yczwp13mz-python-2.7.14-env/bin/python"
/nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3/share/inkscape/extensions/dpiswitcher.py: interpreter directive changed from "/usr/bin/env python " to "/nix/store/87ak8lm3vzc476vv8ljia13yczwp13mz-python-2.7.14-env/bin/python"
checking for references to /build in /nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3...
/nix/store/1r3fvgp4sybmcibzqvahsk3g0aaxwk6c-inkscape-0.92.3
```
