From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcalc: init at 1.2
Date: Sat, 14 Apr 2018 15:56:39 +0000
Message-ID: <38755.c381338982@nixpkgs.nixlore.dev>
In-Reply-To: <38755@nixpkgs.nixlore.dev>
References: <38755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38755#issuecomment-381338982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38755&attempt_id=bd5c715d-d693-400b-aa3e-4d445502f272)

Attempted: lrcalc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2
shrinking /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2/lib/liblrcalc.so.1.0.1
shrinking /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2/bin/lrcalc
shrinking /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2/bin/schubmult
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2/lib  /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2/bin 
patching script interpreter paths in /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2
checking for references to /build in /nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2...
/nix/store/advwa47a7sy7m4p0225xhyi79md4pxvl-lrcalc-1.2
```
