From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.2 -> 1.0.3
Date: Sun, 08 Apr 2018 00:44:33 +0000
Message-ID: <38580.c379509765@nixpkgs.nixlore.dev>
In-Reply-To: <38580@nixpkgs.nixlore.dev>
References: <38580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38580#issuecomment-379509765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38580&attempt_id=853a8d4a-0553-4377-a506-88d3ab0afb71)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3/bin/containerd-stress
shrinking /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3/bin/ctr
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3/bin
patching script interpreter paths in /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3
checking for references to /build in /nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3...
cannot find section .dynamic
/nix/store/h34ncc510l56b8vf4vpbqm52xr76wfwr-containerd-1.0.3
```
