From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.0 -> 1.1.1
Date: Wed, 11 Jul 2018 13:12:04 +0000
Message-ID: <43349.c404163611@nixpkgs.nixlore.dev>
In-Reply-To: <43349@nixpkgs.nixlore.dev>
References: <43349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43349#issuecomment-404163611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43349&attempt_id=6b4d1127-26ca-42cf-b6f8-6a67be8bafc4)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1/bin/containerd-stress
shrinking /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1/bin/ctr
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1/bin
patching script interpreter paths in /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1
checking for references to /build in /nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1...
cannot find section .dynamic
/nix/store/8p26y8j05l4xgf834v75cpciacbrv25k-containerd-1.1.1
```
