From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: 1.8.0 -> 1.8.4
Date: Tue, 27 Feb 2018 03:45:21 +0000
Message-ID: <35735.c368737868@nixpkgs.nixlore.dev>
In-Reply-To: <35735@nixpkgs.nixlore.dev>
References: <35735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35735#issuecomment-368737868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35735&attempt_id=c7083843-76f1-4515-970a-9c7e26196604)

Partial log (click to expand)
```
-- Installing: /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4/include/json/version.h
-- Installing: /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4/include/json/writer.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4
shrinking /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4/lib/libjsoncpp.so.1.8.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4/lib
patching script interpreter paths in /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4
checking for references to /build in /nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4...
/nix/store/gg8am8mpn3ba91anhdl6cg5wrybfxvcv-jsoncpp-1.8.4
```
