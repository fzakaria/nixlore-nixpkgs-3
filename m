From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 03:38:47 +0000
Message-ID: <51180.c442695091@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442695091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=6403f7fc-2699-4ccd-86ec-3d4700e2158d)

Attempted: luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3zym2iq3g4hc3lkpsqwpib1b0l0x7ail-libXv-1.0.11-dev
checking for references to /build/ in /nix/store/3zym2iq3g4hc3lkpsqwpib1b0l0x7ail-libXv-1.0.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2s0fb8ggirf2p238ir6529z40l133fz-libXv-1.0.11-devdoc
gzipping man pages under /nix/store/c2s0fb8ggirf2p238ir6529z40l133fz-libXv-1.0.11-devdoc/share/man/
strip is /nix/store/yldzqb0x7gmycr1z0sa8h640lyr9gl84-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c2s0fb8ggirf2p238ir6529z40l133fz-libXv-1.0.11-devdoc
checking for references to /build/ in /nix/store/c2s0fb8ggirf2p238ir6529z40l133fz-libXv-1.0.11-devdoc...
/nix/store/9kj58cn5lm2mcjzynmc15mrvc52p3vjc-lua5.2-socket-3.0-rc1
/nix/store/h0fv5n55qw8ihw6wr851snqk9qipfr9k-libX11-1.6.7
/nix/store/pd65mb184s4cib47ksz6y38drhr2mc6i-libXv-1.0.11
```
