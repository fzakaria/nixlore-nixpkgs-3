From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Mon, 19 Nov 2018 22:38:49 +0000
Message-ID: <50797.c440067921@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440067921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=ccc87752-d583-4c1e-8628-dbc93599e35a)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/lib/elfutils/libebl_i386-0.175.so
shrinking /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/lib/libasm-0.175.so
shrinking /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/lib/libdw-0.175.so
shrinking /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/lib/libelf-0.175.so
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/lib  /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/bin
patching script interpreter paths in /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175
/nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175...
/nix/store/qxp54j3sia9ph6fbzrgpmbj9951j0z5b-elfutils-0.175
```
