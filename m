From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: 2.1.1 -> 2.2.0
Date: Thu, 29 Mar 2018 23:42:07 +0000
Message-ID: <38089.c377404916@nixpkgs.nixlore.dev>
In-Reply-To: <38089@nixpkgs.nixlore.dev>
References: <38089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38089#issuecomment-377404916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38089&attempt_id=7f548d30-3d48-4d9f-b6a9-b60de488fd5c)

Attempted: knot-resolver

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0/lib  /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0/sbin
patching script interpreter paths in /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0
checking for references to /build in /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0...
moving /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0/sbin/* to /nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wkyakmkzwdgal0j35ic792kmp2f6bqv1-knot-resolver-2.2.0-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkyakmkzwdgal0j35ic792kmp2f6bqv1-knot-resolver-2.2.0-dev/lib
patching script interpreter paths in /nix/store/wkyakmkzwdgal0j35ic792kmp2f6bqv1-knot-resolver-2.2.0-dev
checking for references to /build in /nix/store/wkyakmkzwdgal0j35ic792kmp2f6bqv1-knot-resolver-2.2.0-dev...
/nix/store/7565fjpxkgz2wzavcy5bqg48rlkyifr1-knot-resolver-2.2.0
```
