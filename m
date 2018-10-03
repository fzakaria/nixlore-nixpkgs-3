From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.0 -> 1.23.1
Date: Wed, 03 Oct 2018 14:55:55 +0000
Message-ID: <47763.c426668396@nixpkgs.nixlore.dev>
In-Reply-To: <47763@nixpkgs.nixlore.dev>
References: <47763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47763#issuecomment-426668396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47763&attempt_id=00ff0179-d470-4226-a44b-80ce36ca64e7)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/8z916jw6wslyy089hr0s8mr0x75gjaxg-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1
shrinking /nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1/lib/libuv.so.1.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1/lib
patching script interpreter paths in /nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1
checking for references to /build in /nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1...
/nix/store/ibymb6b7ir1x9gz2q7mdq892vjfhwg8n-libuv-1.23.1
```
