From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.1 -> 3.6.2
Date: Fri, 17 Aug 2018 21:39:44 +0000
Message-ID: <45175.c413995068@nixpkgs.nixlore.dev>
In-Reply-To: <45175@nixpkgs.nixlore.dev>
References: <45175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45175#issuecomment-413995068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45175&attempt_id=2afbe823-ed27-47e2-855f-6a53790a1262)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/sbin/setpci
shrinking /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/sbin/lspci
shrinking /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/lib/libpci.so.3.6.2
gzipping man pages under /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/share/man/
strip is /nix/store/ibqlkz3g28vg3xzdjdvzdll722xc0ps9-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/lib  /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/sbin
patching script interpreter paths in /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2
checking for references to /build in /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2...
moving /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/sbin/* to /nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2/bin
/nix/store/kx9hlqjb1li56cmp3a8jphw6cnf329rk-pciutils-3.6.2
```
