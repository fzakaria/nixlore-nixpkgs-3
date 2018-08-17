From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.14.1 -> 2.15.0
Date: Fri, 17 Aug 2018 07:25:27 +0000
Message-ID: <45204.c413781286@nixpkgs.nixlore.dev>
In-Reply-To: <45204@nixpkgs.nixlore.dev>
References: <45204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45204#issuecomment-413781286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45204&attempt_id=813dc417-dfce-451f-9351-2985f7a95fb9)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib
patching script interpreter paths in /nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0
/nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0/lib/librealsense2.2.15.0.dylib: fixing dylib
/nix/store/z2p8gp07hyx7rb9in19p4caw6105153k-librealsense-2.15.0
```
