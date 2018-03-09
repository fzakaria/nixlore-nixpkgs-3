From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Fri, 09 Mar 2018 10:44:42 +0000
Message-ID: <36625.c371778550@nixpkgs.nixlore.dev>
In-Reply-To: <36625@nixpkgs.nixlore.dev>
References: <36625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36625#issuecomment-371778550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36625&attempt_id=b1c9abde-2fe9-4ffb-8a2a-5acc87df6580)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ax3azklykp6v25ghhkvf41296x46g4ch-nghttp2-1.31.0-dev/lib
patching script interpreter paths in /nix/store/ax3azklykp6v25ghhkvf41296x46g4ch-nghttp2-1.31.0-dev
checking for references to /build in /nix/store/ax3azklykp6v25ghhkvf41296x46g4ch-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9645ivyy6dgn11a5ll3paq30lfsi8bfr-nghttp2-1.31.0-lib
shrinking /nix/store/9645ivyy6dgn11a5ll3paq30lfsi8bfr-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9645ivyy6dgn11a5ll3paq30lfsi8bfr-nghttp2-1.31.0-lib/lib
patching script interpreter paths in /nix/store/9645ivyy6dgn11a5ll3paq30lfsi8bfr-nghttp2-1.31.0-lib
checking for references to /build in /nix/store/9645ivyy6dgn11a5ll3paq30lfsi8bfr-nghttp2-1.31.0-lib...
/nix/store/8150cyhj74hwdqcg4v797gnap74if5q4-nghttp2-1.31.0-bin
```
