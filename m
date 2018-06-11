From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2018-03-10 -> 2018-06-12
Date: Mon, 11 Jun 2018 13:35:55 +0000
Message-ID: <41818.c396245287@nixpkgs.nixlore.dev>
In-Reply-To: <41818@nixpkgs.nixlore.dev>
References: <41818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41818#issuecomment-396245287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41818&attempt_id=7a02633b-d791-4957-b68d-22415e9f2166)

Attempted: kicad-unstable

Partial log (click to expand)
```
shrinking /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2/lib/libTKXmlXCAF.so.10.0.0
shrinking /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2/lib/libTKBinXCAF.so.10.0.0
shrinking /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2/lib/libTKXDEIGES.so.10.0.0
shrinking /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2/lib/libTKXDESTEP.so.10.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2/lib
patching script interpreter paths in /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2
checking for references to /build in /nix/store/ws8yfs67474xv787jym3jb9wc8zsw501-opencascade-oce-0.17.2...
cannot build derivation '/nix/store/1ns11mf6f3g9kxy225v0p5zvgfb9q3c4-kicad-unstable-2018-06-10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ns11mf6f3g9kxy225v0p5zvgfb9q3c4-kicad-unstable-2018-06-10.drv' failed
```
