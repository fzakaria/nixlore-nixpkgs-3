From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: 2.0.0 -> 2.1.0
Date: Sun, 25 Mar 2018 21:23:22 +0000
Message-ID: <37796.c376004673@nixpkgs.nixlore.dev>
In-Reply-To: <37796@nixpkgs.nixlore.dev>
References: <37796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37796#issuecomment-376004673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37796&attempt_id=be857cd5-5889-4a8e-a239-64ae1904e996)

Attempted: glew

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7gpx6qj3rpglx7c9yy7vnpd2vd3sacx-glew-2.1.0/lib
patching script interpreter paths in /nix/store/z7gpx6qj3rpglx7c9yy7vnpd2vd3sacx-glew-2.1.0
/nix/store/z7gpx6qj3rpglx7c9yy7vnpd2vd3sacx-glew-2.1.0/lib/libGLEW.2.1.0.dylib: fixing dylib
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1n2k5d001k7xyp4nba4h75xgnx6nrzy-glew-2.1.0-dev/lib
patching script interpreter paths in /nix/store/x1n2k5d001k7xyp4nba4h75xgnx6nrzy-glew-2.1.0-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bn2g28d8jm1f6s89f305q8gwc4hg7kpw-glew-2.1.0-doc
/nix/store/1ddsgl8kma9s41l3rvy82wbaax06j73c-glew-2.1.0-bin
```
