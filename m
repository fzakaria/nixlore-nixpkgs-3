From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper: gnome2 cleanup
Date: Tue, 29 May 2018 19:32:54 +0000
Message-ID: <41170.c392913739@nixpkgs.nixlore.dev>
In-Reply-To: <41170@nixpkgs.nixlore.dev>
References: <41170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41170#issuecomment-392913739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41170&attempt_id=6b94d5ee-4159-477c-8379-81184b735ac4)

Attempted: hyper

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4svrpwwsb6d84j77pqvmzfsrprklp2w-hyper-2.0.0/bin
patching script interpreter paths in /nix/store/a4svrpwwsb6d84j77pqvmzfsrprklp2w-hyper-2.0.0
/nix/store/a4svrpwwsb6d84j77pqvmzfsrprklp2w-hyper-2.0.0/opt/Hyper/resources/bin/hyper: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/a4svrpwwsb6d84j77pqvmzfsrprklp2w-hyper-2.0.0...
/nix/store/a4svrpwwsb6d84j77pqvmzfsrprklp2w-hyper-2.0.0
```
