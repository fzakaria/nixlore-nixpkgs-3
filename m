From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.1 -> 1.0.2
Date: Mon, 26 Feb 2018 02:10:01 +0000
Message-ID: <35598.c368370239@nixpkgs.nixlore.dev>
In-Reply-To: <35598@nixpkgs.nixlore.dev>
References: <35598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35598#issuecomment-368370239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35598&attempt_id=43b9c593-57fe-4f5a-8660-0783717d8bee)

Partial log (click to expand)
```
shrinking /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2/bin/containerd-stress
shrinking /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2/bin/containerd
shrinking /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2/bin/containerd-shim
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2/bin 
patching script interpreter paths in /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2
checking for references to /tmp/nix-build-containerd-1.0.2.drv-0 in /nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2...
cannot find section .dynamic
/nix/store/r3k13i9mxm9bsm21d3s0fd35adf53gxr-containerd-1.0.2
```
