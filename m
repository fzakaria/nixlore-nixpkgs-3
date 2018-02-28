From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.9.5 -> 0.11.3
Date: Wed, 28 Feb 2018 17:02:13 +0000
Message-ID: <35991.c369307738@nixpkgs.nixlore.dev>
In-Reply-To: <35991@nixpkgs.nixlore.dev>
References: <35991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35991#issuecomment-369307738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35991&attempt_id=b234e951-2b34-4863-bdef-8b0d3ac2a093)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3
shrinking /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3/lib/librdkafka++.so.1
shrinking /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3/lib/librdkafka.so.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3/lib
patching script interpreter paths in /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3
checking for references to /build in /nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3...
/nix/store/81av2npvm8qbg642nfdn9pil4qgrkbf1-rdkafka-0.11.3
```
