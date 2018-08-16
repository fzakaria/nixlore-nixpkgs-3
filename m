From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.77.0 -> 1.1.82.0
Date: Thu, 16 Aug 2018 17:58:16 +0000
Message-ID: <45124.c413632347@nixpkgs.nixlore.dev>
In-Reply-To: <45124@nixpkgs.nixlore.dev>
References: <45124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45124#issuecomment-413632347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45124&attempt_id=8cdb1b87-3bcd-47e9-b361-54e139f15477)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0
shrinking /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0/bin/vulkaninfo
shrinking /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0/bin/cube
shrinking /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0/bin/cubepp
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0/bin
patching script interpreter paths in /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0
checking for references to /build in /nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0...
/nix/store/0rjn738mkcws81c228i0i0qq323bj0ps-vulkan-tools-1.1.82.0
```
