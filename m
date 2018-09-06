From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parity-beta: 2.0.1 -> 2.0.3, parity: 1.11.8 -> 1.11.10
Date: Thu, 06 Sep 2018 16:22:37 +0000
Message-ID: <46160.c419156127@nixpkgs.nixlore.dev>
In-Reply-To: <46160@nixpkgs.nixlore.dev>
References: <46160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46160#issuecomment-419156127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46160&attempt_id=66b3a710-b0a2-4d86-80e7-436118f9116b)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3
shrinking /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3/bin/librlp_derive.so
shrinking /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3/bin/parity
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3/bin
patching script interpreter paths in /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3
checking for references to /build in /nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3...
/nix/store/86fqz8h5mz9g79rxlj13b0nhsggkm2yn-parity-1.11.10
/nix/store/dshc39d4x6wcy4k3x02g1hmr34nwphyn-parity-2.0.3
```
