From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: 9.100.5 -> 9.200.4
Date: Sat, 10 Nov 2018 17:43:36 +0000
Message-ID: <50199.c437601951@nixpkgs.nixlore.dev>
In-Reply-To: <50199@nixpkgs.nixlore.dev>
References: <50199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50199#issuecomment-437601951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50199&attempt_id=ebf4d3fd-dc76-41e9-88e9-9739577a22dd)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4
shrinking /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4/lib/libarmadillo.so.9.200.4
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4/lib
patching script interpreter paths in /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4
checking for references to /build in /nix/store/rlg4ddci0anx99fn9q3rqc93fcswnnrz-armadillo-9.200.4...
```
