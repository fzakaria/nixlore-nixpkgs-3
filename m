From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.1 -> 0.11.2
Date: Fri, 30 Mar 2018 16:47:17 +0000
Message-ID: <38128.c377567407@nixpkgs.nixlore.dev>
In-Reply-To: <38128@nixpkgs.nixlore.dev>
References: <38128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38128#issuecomment-377567407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38128&attempt_id=e605535f-aa76-40e8-a210-a4e7abea9cca)

Attempted: umockdev

Partial log (click to expand)
```
shrinking /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/bin/umockdev-record
shrinking /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/bin/umockdev-run
shrinking /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/lib/libumockdev.so.0.3.0
shrinking /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/lib/libumockdev-preload.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/lib  /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/bin
patching script interpreter paths in /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2
/nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2...
/nix/store/c99li843zvz4bl3z3aa5z888shg6mzc1-umockdev-0.11.2
```
