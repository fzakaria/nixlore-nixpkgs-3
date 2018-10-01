From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala: 2.12.6 -> 2.12.7
Date: Mon, 01 Oct 2018 00:26:12 +0000
Message-ID: <47571.c425763669@nixpkgs.nixlore.dev>
In-Reply-To: <47571@nixpkgs.nixlore.dev>
References: <47571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47571#issuecomment-425763669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47571&attempt_id=a83290f9-3a24-4aa1-85c1-fa7ceca04e9f)

Attempted: scala

Partial log (click to expand)
```
gzipping man pages under /nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/lib  /nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin
patching script interpreter paths in /nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin/.scalac-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin/.scaladoc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin/.scalap-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin/.scala-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7/bin/.fsc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/lc3fndb2fz500zvmm82kymrcv2wx0inc-scala-2.12.7
```
