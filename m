From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.1 -> 8.600.0
Date: Wed, 04 Jul 2018 23:49:02 +0000
Message-ID: <43059.c402572947@nixpkgs.nixlore.dev>
In-Reply-To: <43059@nixpkgs.nixlore.dev>
References: <43059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43059#issuecomment-402572947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43059&attempt_id=7c79f397-a6b9-425f-84a1-9c147629a229)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0
shrinking /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0/lib/libarmadillo.so.8.600.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0/lib
patching script interpreter paths in /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0
checking for references to /build in /nix/store/46i5qz92lnbk36r4ghzi2rnigkjjj6b4-armadillo-8.600.0...
```
