From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 28 Oct 2018 01:21:58 +0000
Message-ID: <48734.c433668477@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-433668477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=cf6358b0-eb84-444a-a15e-a0444f582284)

Attempted: cairo

Partial log (click to expand)
```
shrinking /nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev/bin/cairo-sphinx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev/lib  /nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev
/nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pq58jxalvmp9m847wbn9phphlnlr68fr-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qpd6da0d6fnxx1li78z7imlnqf8w0sgy-cairo-1.16.0-devdoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qpd6da0d6fnxx1li78z7imlnqf8w0sgy-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/qpd6da0d6fnxx1li78z7imlnqf8w0sgy-cairo-1.16.0-devdoc...
```
