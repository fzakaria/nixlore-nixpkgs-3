From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.15.0 -> 3.15.3
Date: Wed, 27 Jun 2018 20:22:26 +0000
Message-ID: <42670.c400816281@nixpkgs.nixlore.dev>
In-Reply-To: <42670@nixpkgs.nixlore.dev>
References: <42670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42670#issuecomment-400816281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42670&attempt_id=65b322be-ed38-4d51-8293-b9624b4da67d)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bpxw1ypcnbj96byvz9ghj4l0mh23m7f1-wolfssl-3.15.3-doc
checking for references to /build in /nix/store/bpxw1ypcnbj96byvz9ghj4l0mh23m7f1-wolfssl-3.15.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/8j5yxmcz50fxlp3dcgryp4c1wfnh919c-wolfssl-3.15.3-lib
shrinking /nix/store/8j5yxmcz50fxlp3dcgryp4c1wfnh919c-wolfssl-3.15.3-lib/lib/libwolfssl.so.18.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8j5yxmcz50fxlp3dcgryp4c1wfnh919c-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/8j5yxmcz50fxlp3dcgryp4c1wfnh919c-wolfssl-3.15.3-lib
checking for references to /build in /nix/store/8j5yxmcz50fxlp3dcgryp4c1wfnh919c-wolfssl-3.15.3-lib...
/nix/store/64hjsmi2gzinf6qn0dfs16c3zzi4rfpx-wolfssl-3.15.3
```
