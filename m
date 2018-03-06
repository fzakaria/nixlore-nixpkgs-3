From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 14:23:58 +0000
Message-ID: <36377.c370797039@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370797039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=61b223be-2c9c-4594-9a11-ca45fbdcebe2)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vc918w77m3l6fdz2lakvkfxrscjkgd3z-SDL2-2.0.7
checking for references to /build in /nix/store/vc918w77m3l6fdz2lakvkfxrscjkgd3z-SDL2-2.0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev/lib  /nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev/bin
patching script interpreter paths in /nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev
/nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/rff89csblvf6fgpnf6birl0asccrv754-SDL2-2.0.7-dev...
/nix/store/yb3ngs5xdr9dd3snvsvbj8cc2v7dx5na-SDL-1.2.15
/nix/store/vc918w77m3l6fdz2lakvkfxrscjkgd3z-SDL2-2.0.7
```
