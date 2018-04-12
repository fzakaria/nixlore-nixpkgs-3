From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 16:26:37 +0000
Message-ID: <38861.c380865052@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380865052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=14cd8e5d-456f-4d58-9061-58ca62272763)

Attempted: brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/wys49n0sbhpzvyd73vkslcdm91id61bm-brotli-1.0.4-dev
checking for references to /tmp/nix-build-brotli-1.0.4.drv-0 in /nix/store/wys49n0sbhpzvyd73vkslcdm91id61bm-brotli-1.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib
shrinking /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib/lib/libbrotlidec.so.1.0.4
shrinking /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib/lib/libbrotlienc.so.1.0.4
shrinking /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib/lib/libbrotlicommon.so.1.0.4
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib/lib
patching script interpreter paths in /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib
checking for references to /tmp/nix-build-brotli-1.0.4.drv-0 in /nix/store/gz4hx0nliqhjs3sxqq0vkgrzv0kb0gqb-brotli-1.0.4-lib...
```
