From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 0.6.1 -> 1.0.0
Date: Tue, 24 Apr 2018 20:09:07 +0000
Message-ID: <39429.c384063231@nixpkgs.nixlore.dev>
In-Reply-To: <39429@nixpkgs.nixlore.dev>
References: <39429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39429#issuecomment-384063231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39429&attempt_id=1f9b93e5-9b9d-4e34-b35b-ffe4f2944461)

Attempted: libwebp

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libwebp-1.0.0.drv-0/libwebp-1.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-libwebp-1.0.0.drv-0/libwebp-1.0.0'
post-installation fixup
gzipping man pages under /nix/store/an49c22h900i1ggbvd634iblc1r9cy0x-libwebp-1.0.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/an49c22h900i1ggbvd634iblc1r9cy0x-libwebp-1.0.0/lib  /nix/store/an49c22h900i1ggbvd634iblc1r9cy0x-libwebp-1.0.0/bin
patching script interpreter paths in /nix/store/an49c22h900i1ggbvd634iblc1r9cy0x-libwebp-1.0.0
/nix/store/an49c22h900i1ggbvd634iblc1r9cy0x-libwebp-1.0.0
```
