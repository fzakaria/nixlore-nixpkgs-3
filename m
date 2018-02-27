From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.8.0 -> 4.9.0
Date: Tue, 27 Feb 2018 05:56:55 +0000
Message-ID: <35794.c368756622@nixpkgs.nixlore.dev>
In-Reply-To: <35794@nixpkgs.nixlore.dev>
References: <35794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35794#issuecomment-368756622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35794&attempt_id=b0bb17b2-7575-4b26-9f8c-dedbe1ec0750)

Partial log (click to expand)
```
mkdir -p /nix/store/3bsvqfbvhk682a20yx4z66jdl1clmxg9-libpfm-4.9.0/lib
install -m 644 libpfm.a /nix/store/3bsvqfbvhk682a20yx4z66jdl1clmxg9-libpfm-4.9.0/lib
install  /nix/store/3bsvqfbvhk682a20yx4z66jdl1clmxg9-libpfm-4.9.0/lib
install: missing destination file operand after '/nix/store/3bsvqfbvhk682a20yx4z66jdl1clmxg9-libpfm-4.9.0/lib'
Try 'install --help' for more information.
make[1]: *** [Makefile:378: install] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libpfm-4.9.0.drv-0/libpfm-4.9.0/lib'
make: *** [Makefile:70: install] Error 2
builder for '/nix/store/ak046wzwjgb269q02nx343w0g88v81id-libpfm-4.9.0.drv' failed with exit code 2
error: build of '/nix/store/ak046wzwjgb269q02nx343w0g88v81id-libpfm-4.9.0.drv' failed
```
