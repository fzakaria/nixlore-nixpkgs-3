From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: add patch to whitelist elementary's agent
Date: Sat, 01 Sep 2018 10:24:20 +0000
Message-ID: <45872.c417848901@nixpkgs.nixlore.dev>
In-Reply-To: <45872@nixpkgs.nixlore.dev>
References: <45872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45872#issuecomment-417848901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45872&attempt_id=ea634d60-06c9-4f43-bda5-4ee972531d27)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xy0iy87r7bs4gq6mbbjr4a19df2l90hf-geoclue-2.4.12-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy0iy87r7bs4gq6mbbjr4a19df2l90hf-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/xy0iy87r7bs4gq6mbbjr4a19df2l90hf-geoclue-2.4.12-dev
checking for references to /build in /nix/store/xy0iy87r7bs4gq6mbbjr4a19df2l90hf-geoclue-2.4.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mjigyrhbxsvdjms8zv8s28ryfb7m7cf0-geoclue-2.4.12-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mjigyrhbxsvdjms8zv8s28ryfb7m7cf0-geoclue-2.4.12-devdoc
checking for references to /build in /nix/store/mjigyrhbxsvdjms8zv8s28ryfb7m7cf0-geoclue-2.4.12-devdoc...
/nix/store/bbwd6lhdf9f5a4b5vkzfvy2xfl2s2xz6-geoclue-2.4.12
```
