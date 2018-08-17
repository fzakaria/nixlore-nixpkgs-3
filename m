From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.1 -> 1.1.2
Date: Fri, 17 Aug 2018 11:19:31 +0000
Message-ID: <45241.c413835111@nixpkgs.nixlore.dev>
In-Reply-To: <45241@nixpkgs.nixlore.dev>
References: <45241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45241#issuecomment-413835111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45241&attempt_id=a24e817b-1c02-41aa-af54-48ff88b41756)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2/bin/ctr
shrinking /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2/bin/containerd
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2/bin
patching script interpreter paths in /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2
checking for references to /build in /nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2...
cannot find section .dynamic
/nix/store/ag3pxf4f8120aimwb4m174p8d5w5z8mb-containerd-1.1.2
```
