From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: fix build w/gcc7
Date: Sat, 17 Mar 2018 18:02:57 +0000
Message-ID: <37264.c373940380@nixpkgs.nixlore.dev>
In-Reply-To: <37264@nixpkgs.nixlore.dev>
References: <37264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37264#issuecomment-373940380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37264&attempt_id=39657041-6db2-4f2e-82a0-f030225238fb)

Attempted: archiveopteryx

Partial log (click to expand)
```
shrinking /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/bin/recorder
shrinking /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/lib/installer
gzipping man pages under /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/lib  /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/bin
patching script interpreter paths in /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0
/nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/lib/contrib/rrdglue: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0/lib/archiveopteryx: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0...
/nix/store/x9x2rb9sr56sy4kvaz0qi5bqmjh29l47-archiveopteryx-3.2.0
```
