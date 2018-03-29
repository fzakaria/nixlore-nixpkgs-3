From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Thu, 29 Mar 2018 19:51:32 +0000
Message-ID: <38063.c377352174@nixpkgs.nixlore.dev>
In-Reply-To: <38063@nixpkgs.nixlore.dev>
References: <38063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38063#issuecomment-377352174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38063&attempt_id=8f1a3ba5-98e4-4123-abba-ffb082d4bb4d)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6viabd9x8wl35v3lwq5f0k2jpdjp5b7p-phonon-qt5-4.10.0/lib
patching script interpreter paths in /nix/store/6viabd9x8wl35v3lwq5f0k2jpdjp5b7p-phonon-qt5-4.10.0
checking for references to /build in /nix/store/6viabd9x8wl35v3lwq5f0k2jpdjp5b7p-phonon-qt5-4.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/64174899j99a86cq4m81c90b9grfcrkf-phonon-qt5-4.10.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/64174899j99a86cq4m81c90b9grfcrkf-phonon-qt5-4.10.0-dev/lib
patching script interpreter paths in /nix/store/64174899j99a86cq4m81c90b9grfcrkf-phonon-qt5-4.10.0-dev
checking for references to /build in /nix/store/64174899j99a86cq4m81c90b9grfcrkf-phonon-qt5-4.10.0-dev...
postPatchMkspecs
```
