From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: 9.100.5 -> 9.200.4
Date: Sun, 11 Nov 2018 00:21:34 +0000
Message-ID: <50199.c437632699@nixpkgs.nixlore.dev>
In-Reply-To: <50199@nixpkgs.nixlore.dev>
References: <50199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50199#issuecomment-437632699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50199&attempt_id=4bef385a-b85c-426a-9a06-e787a163685e)

Attempted: armadillo

The following builds were skipped because they don't evaluate on x86_64-darwin: gnss-sdr

Partial log (click to expand)
```
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/lib/libarmadillo.dylib
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloLibraryDepends.cmake
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloLibraryDepends-release.cmake
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/lib/pkgconfig/armadillo.pc
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4/lib
patching script interpreter paths in /nix/store/5xbla01ilyv1vmqg9nmsvrzba8svxqs8-armadillo-9.200.4
```
