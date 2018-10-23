From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.6 -> 1.0.7
Date: Tue, 23 Oct 2018 16:54:42 +0000
Message-ID: <48874.c432330383@nixpkgs.nixlore.dev>
In-Reply-To: <48874@nixpkgs.nixlore.dev>
References: <48874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48874#issuecomment-432330383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48874&attempt_id=1c5dd6f8-0d14-400f-be4f-69a9c0f9aa3c)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/6nfr1mycib6kvyg8973xwydnmcxrc9ja-brotli-1.0.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib
shrinking /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib/lib/libbrotlicommon.so.1.0.7
shrinking /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib/lib/libbrotlidec.so.1.0.7
shrinking /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib/lib/libbrotlienc.so.1.0.7
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib/lib
patching script interpreter paths in /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib
checking for references to /build in /nix/store/x5m2da3g3x2x7l6c8gsxna1910jjzy7i-brotli-1.0.7-lib...
/nix/store/xaqc8a6781v43g0n4fr454fwj7pmlh1q-brotli-1.0.7
```
