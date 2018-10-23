From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.82.0 -> 1.1.85
Date: Tue, 23 Oct 2018 08:32:41 +0000
Message-ID: <48861.c432150070@nixpkgs.nixlore.dev>
In-Reply-To: <48861@nixpkgs.nixlore.dev>
References: <48861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48861#issuecomment-432150070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48861&attempt_id=a93fa11b-1b2f-4171-8814-c7624d9b87cd)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85
shrinking /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85/bin/vulkaninfo
shrinking /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85/bin/cubepp
shrinking /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85/bin/cube
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85/bin
patching script interpreter paths in /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85
checking for references to /build in /nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85...
/nix/store/ny47iapzqkrjfbdv7xqnhj81gykbk1m7-vulkan-tools-1.1.85
```
