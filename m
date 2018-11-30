From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: fix sha256 hash
Date: Fri, 30 Nov 2018 17:59:10 +0000
Message-ID: <51290.c443286802@nixpkgs.nixlore.dev>
In-Reply-To: <51290@nixpkgs.nixlore.dev>
References: <51290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51290#issuecomment-443286802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51290&attempt_id=58b3e865-9503-4902-857c-b384c22c34cf)

Attempted: nordic

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4m14sak98qv3rwfijhirl4mgvswwqjg0-nordic-1.3.0
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4m14sak98qv3rwfijhirl4mgvswwqjg0-nordic-1.3.0
checking for references to /build/ in /nix/store/4m14sak98qv3rwfijhirl4mgvswwqjg0-nordic-1.3.0...
/nix/store/4m14sak98qv3rwfijhirl4mgvswwqjg0-nordic-1.3.0
```
