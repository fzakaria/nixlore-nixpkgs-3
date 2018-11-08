From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image: 2.0.3 -> 2.0.4
Date: Thu, 08 Nov 2018 21:34:05 +0000
Message-ID: <49946.c437164002@nixpkgs.nixlore.dev>
In-Reply-To: <49946@nixpkgs.nixlore.dev>
References: <49946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49946#issuecomment-437164002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49946&attempt_id=78de8e0d-5ac9-400a-81ff-7451ddf2266d)

Attempted: SDL2_image

Partial log (click to expand)
```
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 SDL2_image.pc '/nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4/lib/pkgconfig'
make[1]: Leaving directory '/build/SDL2_image-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4
shrinking /nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4/lib/libSDL2_image-2.0.so.0.2.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4/lib
patching script interpreter paths in /nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4
checking for references to /build in /nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4...
/nix/store/1b3xxw46n8bx3px1hbcpn4x6qxbks7b4-SDL2_image-2.0.4
```
