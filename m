From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Thu, 09 Aug 2018 14:57:39 +0000
Message-ID: <44755.c411787603@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411787603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=9b91a482-5d3b-4d04-a43e-36a381312dce)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib
patching script interpreter paths in /nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1
/nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1/lib/librealsense2.2.14.1.dylib: fixing dylib
/nix/store/47jz3z1cziavyzi9w1l3qnsn9hbf8i9b-librealsense-2.14.1
```
