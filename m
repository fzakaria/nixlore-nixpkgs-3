From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sat, 10 Nov 2018 18:24:26 +0000
Message-ID: <50179.c437605561@nixpkgs.nixlore.dev>
In-Reply-To: <50179@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#issuecomment-437605561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50179&attempt_id=a53fd3f3-aeab-49c8-8ec8-d3332ea4f80b)

Attempted: R

Partial log (click to expand)
```
shrinking /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/lib/R/library/methods/libs/methods.so
shrinking /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/lib/R/library/graphics/libs/graphics.so
shrinking /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/lib/R/library/utils/libs/utils.so
shrinking /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/lib/R/library/grid/libs/grid.so
shrinking /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/bin/Rscript
gzipping man pages under /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/lib  /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1/bin
patching script interpreter paths in /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1
checking for references to /build in /nix/store/g8ac5fs0gc6xm9ff5yw31ar3wjg0dzwj-R-3.5.1...
```
