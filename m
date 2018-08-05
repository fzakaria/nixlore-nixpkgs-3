From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.4.27 -> 1.4.29
Date: Sun, 05 Aug 2018 14:31:18 +0000
Message-ID: <44503.c410524019@nixpkgs.nixlore.dev>
In-Reply-To: <44503@nixpkgs.nixlore.dev>
References: <44503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44503#issuecomment-410524019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44503&attempt_id=17154bc0-cc41-4d11-b073-e5c437f8b90f)

Attempted: ccid

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/ccid-1.4.29'
make[1]: Leaving directory '/build/ccid-1.4.29'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fpf4wwqqmf3fcj1qfbby9p4gv252ms04-ccid-1.4.29
shrinking /nix/store/fpf4wwqqmf3fcj1qfbby9p4gv252ms04-ccid-1.4.29/pcsc/drivers/ifd-ccid.bundle/Contents/Linux/libccid.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fpf4wwqqmf3fcj1qfbby9p4gv252ms04-ccid-1.4.29
checking for references to /build in /nix/store/fpf4wwqqmf3fcj1qfbby9p4gv252ms04-ccid-1.4.29...
/nix/store/fpf4wwqqmf3fcj1qfbby9p4gv252ms04-ccid-1.4.29
```
