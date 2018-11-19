From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 01:53:55 +0000
Message-ID: <50527.c439748793@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439748793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=6006720c-3402-4cee-8f80-52bc58c95e6b)

Attempted: meson, ninja

Partial log (click to expand)
```
bootstrap complete.  rebuilding...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvq00k7ch3kdzlwgdg0sax8ink6z1xsr-ninja-1.8.2
shrinking /nix/store/rvq00k7ch3kdzlwgdg0sax8ink6z1xsr-ninja-1.8.2/bin/ninja
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvq00k7ch3kdzlwgdg0sax8ink6z1xsr-ninja-1.8.2/bin
patching script interpreter paths in /nix/store/rvq00k7ch3kdzlwgdg0sax8ink6z1xsr-ninja-1.8.2
checking for references to /build/ in /nix/store/rvq00k7ch3kdzlwgdg0sax8ink6z1xsr-ninja-1.8.2...
error: build of '/nix/store/0vb7x0jzn1gjczqnacyvrxrpc4c9qq3a-meson-0.48.2.drv' failed
```
