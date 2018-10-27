From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfml: 2.5.0 -> 2.5.1
Date: Sat, 27 Oct 2018 12:10:35 +0000
Message-ID: <48907.c433615106@nixpkgs.nixlore.dev>
In-Reply-To: <48907@nixpkgs.nixlore.dev>
References: <48907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48907#issuecomment-433615106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48907&attempt_id=a2978404-6c23-47df-9d07-9ba59adc9168)

Attempted: sfml

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1
shrinking /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib/libsfml-audio.so.2.5.1
shrinking /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib/libsfml-system.so.2.5.1
shrinking /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib/libsfml-network.so.2.5.1
shrinking /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib/libsfml-graphics.so.2.5.1
shrinking /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib/libsfml-window.so.2.5.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1/lib
patching script interpreter paths in /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1
checking for references to /build in /nix/store/d3a5kfq200hawl93yd5zw7ckyi16nkfp-sfml-2.5.1...
```
