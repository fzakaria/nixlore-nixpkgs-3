From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.5.0 -> 1.6.1
Date: Fri, 24 Aug 2018 01:45:33 +0000
Message-ID: <45531.c415625680@nixpkgs.nixlore.dev>
In-Reply-To: <45531@nixpkgs.nixlore.dev>
References: <45531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45531#issuecomment-415625680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45531&attempt_id=ea9b38c7-d560-40e2-b3bb-de72c2befaa6)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1
shrinking /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/bin/yubico-piv-tool
shrinking /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/lib/libykpiv.so.1.4.3
shrinking /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/lib/libykcs11.so.1.4.3
gzipping man pages under /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/share/man/
/nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/lib  /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1/bin
patching script interpreter paths in /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1
checking for references to /build in /nix/store/z52x77whnc83lxnf0x1ls53m0686xf5p-yubico-piv-tool-1.6.1...
```
