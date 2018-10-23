From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.82.0 -> 1.1.85
Date: Tue, 23 Oct 2018 08:33:08 +0000
Message-ID: <48861.c432150246@nixpkgs.nixlore.dev>
In-Reply-To: <48861@nixpkgs.nixlore.dev>
References: <48861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48861#issuecomment-432150246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48861&attempt_id=2161be28-a273-4248-878f-8293aea1b721)

Attempted: vulkan-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85
shrinking /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85/bin/vulkaninfo
shrinking /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85/bin/cube
shrinking /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85/bin/cubepp
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85/bin
patching script interpreter paths in /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85
checking for references to /build in /nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85...
/nix/store/i8m5fjj91ghan9fp7w1dx76azqbkjyjj-vulkan-tools-1.1.85
```
