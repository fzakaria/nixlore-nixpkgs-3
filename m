From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.85 -> 1.1.85.0
Date: Thu, 01 Nov 2018 22:23:03 +0000
Message-ID: <49615.c435207284@nixpkgs.nixlore.dev>
In-Reply-To: <49615@nixpkgs.nixlore.dev>
References: <49615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49615#issuecomment-435207284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49615&attempt_id=afc69e88-1a5e-474f-8aad-0e9504ac2844)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0
shrinking /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0/bin/vulkaninfo
shrinking /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0/bin/cube
shrinking /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0/bin/cubepp
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0/bin
patching script interpreter paths in /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0
checking for references to /build in /nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0...
/nix/store/m3b4b1b0lw3lbp5jcm4lh5hx2i6z0ha8-vulkan-tools-1.1.85.0
```
