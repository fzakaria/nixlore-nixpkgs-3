From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.4.0 -> 1.8.0
Date: Mon, 26 Feb 2018 07:14:31 +0000
Message-ID: <35647.c368410273@nixpkgs.nixlore.dev>
In-Reply-To: <35647@nixpkgs.nixlore.dev>
References: <35647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35647#issuecomment-368410273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35647&attempt_id=286b8fed-25e0-4b07-b609-456b7883c2f2)

Partial log (click to expand)
```
-- Installing: /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0
shrinking /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0/bin/flatc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0/lib  /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0/bin
patching script interpreter paths in /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0
checking for references to /build in /nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0...
/nix/store/a4j7zcvlkxb8vvpnhk15qzgl9gzv7sqr-flatbuffers-1.8.0
```
