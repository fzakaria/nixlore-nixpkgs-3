From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 10:19:11 +0000
Message-ID: <44922.c412824681@nixpkgs.nixlore.dev>
In-Reply-To: <44922@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#issuecomment-412824681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44922&attempt_id=7457a494-7f2d-407a-982d-b3ddc6ce9442)

Attempted: darktable

Partial log (click to expand)
```
-- Installing: /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9/lib/cmake/pugixml/pugixml-config-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9
shrinking /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9/lib/libpugixml.so.1.9
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9/lib
patching script interpreter paths in /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9
checking for references to /build in /nix/store/mpfvyra47lhbd7h7crzi02cl88y6zmgp-pugixml-1.9...
cannot build derivation '/nix/store/nv3ypcpgn1hxv5kbnv1a6d376fvma1c5-darktable-2.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nv3ypcpgn1hxv5kbnv1a6d376fvma1c5-darktable-2.4.4.drv' failed
```
