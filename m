From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.600.0 -> 9.100.5
Date: Fri, 17 Aug 2018 14:17:58 +0000
Message-ID: <45266.c413880496@nixpkgs.nixlore.dev>
In-Reply-To: <45266@nixpkgs.nixlore.dev>
References: <45266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45266#issuecomment-413880496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45266&attempt_id=d02dac8e-59ff-4bc0-bf53-6d19272215d5)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5
shrinking /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5/lib/libarmadillo.so.9.100.5
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5/lib
patching script interpreter paths in /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5
checking for references to /build in /nix/store/1f59bbwfiivx7h4a9ljgr1yacscsfrbh-armadillo-9.100.5...
```
