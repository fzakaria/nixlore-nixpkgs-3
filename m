From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf 1.175 -> 1.178
Date: Wed, 28 Feb 2018 00:54:07 +0000
Message-ID: <35889.c369081756@nixpkgs.nixlore.dev>
In-Reply-To: <35889@nixpkgs.nixlore.dev>
References: <35889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35889#issuecomment-369081756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35889&attempt_id=32f6dab2-438b-4439-84d2-67e1dc3d7e93)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jnky6ph3z796gv55fbs4dhaajwcsf34b-bdf2psf-1.178
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnky6ph3z796gv55fbs4dhaajwcsf34b-bdf2psf-1.178/bin 
patching script interpreter paths in /nix/store/jnky6ph3z796gv55fbs4dhaajwcsf34b-bdf2psf-1.178
checking for references to /tmp/nix-build-bdf2psf-1.178.drv-0 in /nix/store/jnky6ph3z796gv55fbs4dhaajwcsf34b-bdf2psf-1.178...
/nix/store/jnky6ph3z796gv55fbs4dhaajwcsf34b-bdf2psf-1.178
```
