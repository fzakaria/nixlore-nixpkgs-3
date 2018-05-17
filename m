From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.0 -> 8.500.1
Date: Thu, 17 May 2018 20:32:58 +0000
Message-ID: <40700.c390001739@nixpkgs.nixlore.dev>
In-Reply-To: <40700@nixpkgs.nixlore.dev>
References: <40700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40700#issuecomment-390001739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40700&attempt_id=f9d861a2-88c4-4cb6-a2ba-10d3b8e5eafa)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1
shrinking /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1/lib/libarmadillo.so.8.500.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1/lib
patching script interpreter paths in /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1
checking for references to /build in /nix/store/r78520gng2n8nnvvlb2qhnb7adm3aqwv-armadillo-8.500.1...
```
