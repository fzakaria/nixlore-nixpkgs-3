From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.85 -> 1.1.85.0
Date: Thu, 01 Nov 2018 22:23:12 +0000
Message-ID: <49615.c435207320@nixpkgs.nixlore.dev>
In-Reply-To: <49615@nixpkgs.nixlore.dev>
References: <49615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49615#issuecomment-435207320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49615&attempt_id=370e2bf9-c3d4-41ae-919a-92cbef07e890)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0
shrinking /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0/bin/vulkaninfo
shrinking /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0/bin/cubepp
shrinking /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0/bin/cube
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0/bin
patching script interpreter paths in /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0
checking for references to /build in /nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0...
/nix/store/84zarqqc7nkdqmhmhjnxpnq51jh7yacg-vulkan-tools-1.1.85.0
```
