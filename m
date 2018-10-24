From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 10:23:23 +0000
Message-ID: <48973.c432601385@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432601385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=87fac204-a0b5-4cfb-a494-d82165242e70)

Attempted: python27Packages.nipy

Partial log (click to expand)
```
shrinking /nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/lib/python2.7/site-packages/nipy/labs/utils/routines.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/lib  /nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin
patching script interpreter paths in /nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2
checking for references to /build in /nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2...
wrapping `/nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin/nipy_3dto4d'...
wrapping `/nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin/nipy_4d_realign'...
wrapping `/nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin/nipy_4dto3d'...
wrapping `/nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin/nipy_diagnose'...
wrapping `/nix/store/pdygqgn5f3jph9yr0ki0b08z64nd8qg2-python2.7-nipy-0.4.2/bin/nipy_tsdiffana'...
```
