From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: 1.10.8 -> 1.11.8; parity-beta: init at 2.0.1
Date: Thu, 02 Aug 2018 19:01:36 +0000
Message-ID: <44170.c410033647@nixpkgs.nixlore.dev>
In-Reply-To: <44170@nixpkgs.nixlore.dev>
References: <44170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44170#issuecomment-410033647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44170&attempt_id=afa63d15-7112-40f5-9ff7-6593953fc7b1)

Attempted: parity, parity-beta

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8
shrinking /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8/bin/librlp_derive.so
shrinking /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8/bin/parity
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8/bin
patching script interpreter paths in /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8
checking for references to /build in /nix/store/1m2bci2svxzqa9ihgvwyif7800gg5v39-parity-1.11.8...
error: build of '/nix/store/xq65sw2njcaywgakyxzvl5pw2hv7fm8q-parity-2.0.1.drv' failed
```
