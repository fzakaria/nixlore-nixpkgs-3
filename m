From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 18:44:41 +0000
Message-ID: <38861.c380906082@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380906082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=f20ff8e3-fec1-4d45-8ddf-f4ffda53cfc7)

Attempted: brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x6vg3gr1z0gpxdw9w9yx315dii55pja0-brotli-1.0.4-dev
checking for references to /tmp/nix-build-brotli-1.0.4.drv-0 in /nix/store/x6vg3gr1z0gpxdw9w9yx315dii55pja0-brotli-1.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib
shrinking /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib/lib/libbrotlidec.so.1.0.4
shrinking /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib/lib/libbrotlienc.so.1.0.4
shrinking /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib/lib/libbrotlicommon.so.1.0.4
strip is /nix/store/p5vqim0g6gk05v9cwgxw6vgl0hc8ldja-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib/lib
patching script interpreter paths in /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib
checking for references to /tmp/nix-build-brotli-1.0.4.drv-0 in /nix/store/kfikn97q6ykxwdd3al33yalx08ws6cn2-brotli-1.0.4-lib...
```
