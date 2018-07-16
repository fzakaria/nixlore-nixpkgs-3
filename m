From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Mon, 16 Jul 2018 22:07:16 +0000
Message-ID: <43644.c405396744@nixpkgs.nixlore.dev>
In-Reply-To: <43644@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#issuecomment-405396744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43644&attempt_id=8c73c789-e72f-4825-b138-bad7187f302a)

Attempted: ksonnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin
shrinking /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin/bin/generate
shrinking /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin/bin/ks
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin/bin
patching script interpreter paths in /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin
checking for references to /build in /nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin...
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
/nix/store/fy0kir0ypzrqc7v1c6fiapyl61i2w73h-ksonnet-0.11.0-bin
```
