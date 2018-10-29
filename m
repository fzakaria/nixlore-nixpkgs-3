From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Mon, 29 Oct 2018 16:41:17 +0000
Message-ID: <49402.c433984028@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-433984028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49402&attempt_id=5b69a3ad-3ee4-451c-96c8-3d8dc6c72f5a)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/k91wcafyi3khzkacnd2v0yd620adds90-mesa-noglu-18.2.2-drivers/lib
patching script interpreter paths in /nix/store/k91wcafyi3khzkacnd2v0yd620adds90-mesa-noglu-18.2.2-drivers
checking for references to /build in /nix/store/k91wcafyi3khzkacnd2v0yd620adds90-mesa-noglu-18.2.2-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/lqi8kbgqcbnb3mgdxaskn8iih9g2blxr-mesa-noglu-18.2.2-osmesa
shrinking /nix/store/lqi8kbgqcbnb3mgdxaskn8iih9g2blxr-mesa-noglu-18.2.2-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqi8kbgqcbnb3mgdxaskn8iih9g2blxr-mesa-noglu-18.2.2-osmesa/lib
patching script interpreter paths in /nix/store/lqi8kbgqcbnb3mgdxaskn8iih9g2blxr-mesa-noglu-18.2.2-osmesa
checking for references to /build in /nix/store/lqi8kbgqcbnb3mgdxaskn8iih9g2blxr-mesa-noglu-18.2.2-osmesa...
/nix/store/0xkrw68haw0v6h8xjyw0117aji5ij9ga-mesa-noglu-18.2.2
```
