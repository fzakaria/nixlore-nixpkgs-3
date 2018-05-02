From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix broken symlink in output
Date: Wed, 02 May 2018 03:40:18 +0000
Message-ID: <39094.c385856080@nixpkgs.nixlore.dev>
In-Reply-To: <39094@nixpkgs.nixlore.dev>
References: <39094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39094#issuecomment-385856080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39094&attempt_id=278baaa8-212d-4fe4-92a4-85365a4c89b8)

Attempted: vulkan-loader

Partial log (click to expand)
```
checking for references to /build in /nix/store/pwf2ahwa2h1j800zf417bdsaik4xgnlv-vulkan-loader-1.1.70.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos
shrinking /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos/bin/smoketest
shrinking /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos/bin/.cube-wrapped
shrinking /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos/bin/.cubepp-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos/bin
patching script interpreter paths in /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos
checking for references to /build in /nix/store/4lv7kcs6zpv0bpy3i63is38klmwbxy3x-vulkan-loader-1.1.70.0-demos...
/nix/store/pb02a21dvvpxhablbh668803180sns5c-vulkan-loader-1.1.70.0
```
