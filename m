From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vxl: fix build by using gcc6
Date: Sun, 11 Mar 2018 18:05:29 +0000
Message-ID: <36817.c372135507@nixpkgs.nixlore.dev>
In-Reply-To: <36817@nixpkgs.nixlore.dev>
References: <36817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36817#issuecomment-372135507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36817&attempt_id=5f0432c9-7493-4c8f-9b1d-f2832be33a74)

Attempted: vxl

Partial log (click to expand)
```
-- Installing: /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1/share/vxl/cmake/VXLConfig.cmake
-- Installing: /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1/share/vxl/cmake/VXLStandardOptions.cmake
-- Installing: /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1/share/vxl/cmake/UseVXL.cmake
-- Installing: /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1/share/vxl/cmake/UseVGUI.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1/lib 
patching script interpreter paths in /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1
checking for references to /tmp/nix-build-vxl-1.17.0-nix1.drv-0 in /nix/store/rnfrydxl3488ac9n3ymi74lm8405jk1c-vxl-1.17.0-nix1...
```
