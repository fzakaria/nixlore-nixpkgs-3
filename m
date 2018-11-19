From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Mon, 19 Nov 2018 15:33:43 +0000
Message-ID: <50738.c439933939@nixpkgs.nixlore.dev>
In-Reply-To: <50738@nixpkgs.nixlore.dev>
References: <50738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50738#issuecomment-439933939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50738&attempt_id=496e4d66-7782-4c14-b37b-7e0ec03ad672)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
shrinking /nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/lib/libhdf5.so.103.0.0
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/lib  /nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/bin
patching script interpreter paths in /nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4
/nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4...
/nix/store/bl9df00nnd3c6aw37gabzbs1dxfybj4r-hdf5-1.10.4
```
