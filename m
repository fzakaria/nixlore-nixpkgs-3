From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdbg: init at 3.0.0
Date: Sun, 14 Oct 2018 09:28:50 +0000
Message-ID: <48071.c429609823@nixpkgs.nixlore.dev>
In-Reply-To: <48071@nixpkgs.nixlore.dev>
References: <48071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48071#issuecomment-429609823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48071&attempt_id=a3c1dad4-ebd7-4c6f-8fa7-765d2765e068)

Attempted: kdbg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7l1x8hi2zanpph76rffgaj3dxm152bf4-kdbg-3.0.0
shrinking /nix/store/7l1x8hi2zanpph76rffgaj3dxm152bf4-kdbg-3.0.0/bin/kdbg
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l1x8hi2zanpph76rffgaj3dxm152bf4-kdbg-3.0.0/bin
patching script interpreter paths in /nix/store/7l1x8hi2zanpph76rffgaj3dxm152bf4-kdbg-3.0.0
checking for references to /build in /nix/store/7l1x8hi2zanpph76rffgaj3dxm152bf4-kdbg-3.0.0...
postPatchMkspecs
postPatchMkspecs
```
