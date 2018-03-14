From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.2 -> 1.9.3
Date: Wed, 14 Mar 2018 22:13:30 +0000
Message-ID: <37031.c373192682@nixpkgs.nixlore.dev>
In-Reply-To: <37031@nixpkgs.nixlore.dev>
References: <37031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37031#issuecomment-373192682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37031&attempt_id=93a37952-3204-4d87-a94c-82e523f0c5d7)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3
shrinking /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3/lib/libbson-1.0.so.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3/lib
patching script interpreter paths in /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3
checking for references to /build in /nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3...
/nix/store/lvkid08dga3blpia7mh2wynvmd175jn5-libbson-1.9.3
```
