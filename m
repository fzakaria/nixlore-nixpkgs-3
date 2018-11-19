From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.16.1 -> 2.16.4
Date: Mon, 19 Nov 2018 11:49:19 +0000
Message-ID: <50711.c439867173@nixpkgs.nixlore.dev>
In-Reply-To: <50711@nixpkgs.nixlore.dev>
References: <50711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50711#issuecomment-439867173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50711&attempt_id=88616729-3cc9-4796-bf53-3086caa7d2f7)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib
patching script interpreter paths in /nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4
/nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4/lib/librealsense2.2.16.4.dylib: fixing dylib
/nix/store/26w197xnim0f1pzm2p8hwkqbic2lx0rw-librealsense-2.16.4
```
