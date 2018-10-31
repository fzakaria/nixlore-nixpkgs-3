From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 18:42:16 +0000
Message-ID: <49542.c434802375@nixpkgs.nixlore.dev>
In-Reply-To: <49542@nixpkgs.nixlore.dev>
References: <49542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49542#issuecomment-434802375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49542&attempt_id=20ba7f77-de5f-4729-80b7-4c611b141c71)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rh6d7cw50cbcnpil7yz56aa4jk8l5cg1-openjpeg-2.3.0/lib  /nix/store/rh6d7cw50cbcnpil7yz56aa4jk8l5cg1-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/rh6d7cw50cbcnpil7yz56aa4jk8l5cg1-openjpeg-2.3.0
checking for references to /build in /nix/store/rh6d7cw50cbcnpil7yz56aa4jk8l5cg1-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/5qahy472bn4zl74d51cl1fvv7pl5nck4-openjpeg-2.3.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qahy472bn4zl74d51cl1fvv7pl5nck4-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/5qahy472bn4zl74d51cl1fvv7pl5nck4-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/5qahy472bn4zl74d51cl1fvv7pl5nck4-openjpeg-2.3.0-dev...
/nix/store/rh6d7cw50cbcnpil7yz56aa4jk8l5cg1-openjpeg-2.3.0
```
