From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.3 -> 1.1.0
Date: Thu, 26 Apr 2018 13:57:47 +0000
Message-ID: <39549.c384650454@nixpkgs.nixlore.dev>
In-Reply-To: <39549@nixpkgs.nixlore.dev>
References: <39549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39549#issuecomment-384650454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39549&attempt_id=f8b50563-d240-426a-8719-ad64e85126db)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0/bin/containerd-stress
shrinking /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0/bin/ctr
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0/bin
patching script interpreter paths in /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0
checking for references to /build in /nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0...
cannot find section .dynamic
/nix/store/58hjrx5lykir9na4525gaw107qgkdxhg-containerd-1.1.0
```
