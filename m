From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:21:17 +0000
Message-ID: <51180.c442701415@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442701415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=589cac4a-6124-4e0e-8900-3f4dcd2960f0)

Attempted: cups, luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/v9ljvl2ilxx31a5jrdhw0qp04y0p644z-cups-2.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l7bkr39dd6z8pz89p4kzw0kdad1a784h-cups-2.2.6-man
gzipping man pages under /nix/store/l7bkr39dd6z8pz89p4kzw0kdad1a784h-cups-2.2.6-man/share/man/
strip is /nix/store/yldzqb0x7gmycr1z0sa8h640lyr9gl84-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l7bkr39dd6z8pz89p4kzw0kdad1a784h-cups-2.2.6-man
checking for references to /build/ in /nix/store/l7bkr39dd6z8pz89p4kzw0kdad1a784h-cups-2.2.6-man...
/nix/store/fwblchmz7s7cx0v038z5azfxnhf5zr8c-cups-2.2.6
/nix/store/9kj58cn5lm2mcjzynmc15mrvc52p3vjc-lua5.2-socket-3.0-rc1
/nix/store/h0fv5n55qw8ihw6wr851snqk9qipfr9k-libX11-1.6.7
/nix/store/pd65mb184s4cib47ksz6y38drhr2mc6i-libXv-1.0.11
```
