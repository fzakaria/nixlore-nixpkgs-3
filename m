From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.4.0 -> 2.4.2
Date: Sun, 18 Nov 2018 06:43:53 +0000
Message-ID: <50543.c439671676@nixpkgs.nixlore.dev>
In-Reply-To: <50543@nixpkgs.nixlore.dev>
References: <50543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50543#issuecomment-439671676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50543&attempt_id=0ec9c4e0-a103-4a58-8509-1027c00cc194)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/lib/python3.6/site-packages/urh/cythonext/path_creator.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/lib/python3.6/site-packages/urh/cythonext/auto_interpretation.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/lib  /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/bin
patching script interpreter paths in /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2
checking for references to /build in /nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2...
wrapping `/nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/bin/urh'...
wrapping `/nix/store/9in7z2xdvwxlch3q95gv3siv7c1fy6lw-urh-2.4.2/bin/urh_cli'...
postPatchMkspecs
```
