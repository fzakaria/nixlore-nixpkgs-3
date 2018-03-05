From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.2 -> 1.0.3
Date: Mon, 05 Mar 2018 23:51:17 +0000
Message-ID: <36361.c370609579@nixpkgs.nixlore.dev>
In-Reply-To: <36361@nixpkgs.nixlore.dev>
References: <36361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36361#issuecomment-370609579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36361&attempt_id=1aea2211-6761-448e-8664-789a71f58c1f)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-brotli-1.0.3.drv-0 in /nix/store/nchz4imr0r3yvz74p3m6i85n0gwwx11j-brotli-1.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib
shrinking /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib/lib/libbrotlicommon.so.1.0.3
shrinking /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib/lib/libbrotlienc.so.1.0.3
shrinking /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib/lib/libbrotlidec.so.1.0.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib/lib 
patching script interpreter paths in /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib
checking for references to /tmp/nix-build-brotli-1.0.3.drv-0 in /nix/store/9g4lz0n5p989a2m5iinlq5nx0ijwb736-brotli-1.0.3-lib...
/nix/store/4z32rq7wy1z9w5k3qkc7y6sgk2lr1ib9-brotli-1.0.3
```
