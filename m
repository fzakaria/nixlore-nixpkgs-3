From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.4 -> 1.9.5
Date: Wed, 02 May 2018 22:40:03 +0000
Message-ID: <39892.c386143454@nixpkgs.nixlore.dev>
In-Reply-To: <39892@nixpkgs.nixlore.dev>
References: <39892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39892#issuecomment-386143454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39892&attempt_id=128e75b4-6386-49cf-a4f8-8bdad1b5743d)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5
shrinking /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5/lib/libbson-1.0.so.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5/lib
patching script interpreter paths in /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5
checking for references to /build in /nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5...
/nix/store/lmn0g67a9wq9f8mg7v2afh111gmsbv6c-libbson-1.9.5
```
