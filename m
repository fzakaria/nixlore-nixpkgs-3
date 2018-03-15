From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.4.8 -> 3.5.0
Date: Thu, 15 Mar 2018 13:38:01 +0000
Message-ID: <37106.c373378171@nixpkgs.nixlore.dev>
In-Reply-To: <37106@nixpkgs.nixlore.dev>
References: <37106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37106#issuecomment-373378171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37106&attempt_id=eca45a7d-ce6f-46e2-a751-f8e5d67ba4b2)

Attempted: sassc

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/sassc-3.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0
shrinking /nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0/bin/sassc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0/bin
patching script interpreter paths in /nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0
checking for references to /build in /nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0...
/nix/store/2ilj26d1fzpbjd8fdjw365ig9k2ss78z-sassc-3.5.0
```
