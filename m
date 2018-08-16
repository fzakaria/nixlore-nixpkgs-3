From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.77.0 -> 1.1.82.0
Date: Thu, 16 Aug 2018 18:00:41 +0000
Message-ID: <45124.c413633091@nixpkgs.nixlore.dev>
In-Reply-To: <45124@nixpkgs.nixlore.dev>
References: <45124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45124#issuecomment-413633091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45124&attempt_id=91d69174-cbb0-46db-889f-f574cafd1022)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0
shrinking /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0/bin/vulkaninfo
shrinking /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0/bin/cubepp
shrinking /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0/bin/cube
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0/bin
patching script interpreter paths in /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0
checking for references to /build in /nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0...
/nix/store/1yviwkfkzydnv2bzhw86kczliqkkszfg-vulkan-tools-1.1.82.0
```
