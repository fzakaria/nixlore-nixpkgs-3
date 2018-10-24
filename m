From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 08:46:21 +0000
Message-ID: <48973.c432568653@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432568653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=730577cb-5b94-492f-9314-03d86522655e)

Attempted: python36Packages.nipy

Partial log (click to expand)
```
shrinking /nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/lib/python3.6/site-packages/nipy/algorithms/registration/_registration.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/lib  /nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin
patching script interpreter paths in /nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2
checking for references to /build in /nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2...
wrapping `/nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin/nipy_diagnose'...
wrapping `/nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin/nipy_4d_realign'...
wrapping `/nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin/nipy_tsdiffana'...
wrapping `/nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin/nipy_4dto3d'...
wrapping `/nix/store/j7s43868zizh53sp2xh3kvjmbj5zswi5-python3.6-nipy-0.4.2/bin/nipy_3dto4d'...
```
