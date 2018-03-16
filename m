From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: use go 1.9 instead of 1.10
Date: Fri, 16 Mar 2018 11:10:32 +0000
Message-ID: <37164.c373682121@nixpkgs.nixlore.dev>
In-Reply-To: <37164@nixpkgs.nixlore.dev>
References: <37164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37164#issuecomment-373682121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37164&attempt_id=e6259a96-2465-433b-a77f-c486290fb299)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5rsaknbrlavsy0pd8v3n37akxyj152a-kubernetes-1.9.1/bin
patching script interpreter paths in /nix/store/b5rsaknbrlavsy0pd8v3n37akxyj152a-kubernetes-1.9.1
gzipping man pages under /nix/store/rccjshbm9vcqwhcys7fgqwkzzp2pazxk-kubernetes-1.9.1-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rccjshbm9vcqwhcys7fgqwkzzp2pazxk-kubernetes-1.9.1-man
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iy4ax5fcccbhg06x18k927sk7w2jkp8m-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/iy4ax5fcccbhg06x18k927sk7w2jkp8m-kubernetes-1.9.1-pause
/nix/store/b5rsaknbrlavsy0pd8v3n37akxyj152a-kubernetes-1.9.1
```
