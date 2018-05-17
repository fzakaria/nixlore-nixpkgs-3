From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: use gcc7 instead of gcc8
Date: Thu, 17 May 2018 20:42:54 +0000
Message-ID: <40704.c390004827@nixpkgs.nixlore.dev>
In-Reply-To: <40704@nixpkgs.nixlore.dev>
References: <40704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40704#issuecomment-390004827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40704&attempt_id=3ca580a7-d665-4ae1-9fbc-4e6e533853e9)

Attempted: hdf5

Partial log (click to expand)
```
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/lib  /nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/bin
patching script interpreter paths in /nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/share/hdf5_examples/hl/run-hl-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/share/hdf5_examples/hl/c/run-hlc-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
/nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/sq6jb5limj5dsxbglam036fnvlfmn81f-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h44c0mlbvaljx5yvfy0zvnip38jfzb5z-hdf5-1.10.2...
```
