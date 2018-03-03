From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sat, 03 Mar 2018 15:14:55 +0000
Message-ID: <35439.c370154637@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370154637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35439&attempt_id=01c785e1-9e73-4179-9278-caa983eddcb9)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-ocaml4.04.2-core_kernel-0.10.0.drv-0 in /nix/store/v99rbljycd5b3p63kpp7qsqkbg2jzphg-ocaml4.04.2-core_kernel-0.10.0...
building path(s) ‘/nix/store/yqks4kxpgbmpnf9lq3sggad8nspldiih-ocaml-bap-1.4.0’
unpacking sources
unpacking source archive /nix/store/gch8cxi2xhh3dvjdd7nnza7708p9rd1q-source
source root is source
patching sources
configuring
configure flags: --prefix=/nix/store/yqks4kxpgbmpnf9lq3sggad8nspldiih-ocaml-bap-1.4.0 --enable-everything --disable-ida --disable-fsi-benchmark --with-llvm-config=/nix/store/9pylfc5v0a5mlg75i5wmd6sq2idfiya9-llvm-3.8.1/bin/llvm-config
builder for ‘/nix/store/ykjzvri5598i4kn1hx61rb833xyc082x-ocaml-bap-1.4.0.drv’ failed with exit code 1
error: build of ‘/nix/store/ykjzvri5598i4kn1hx61rb833xyc082x-ocaml-bap-1.4.0.drv’ failed
```
