From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfml: 2.5.0 -> 2.5.1
Date: Sat, 27 Oct 2018 12:10:26 +0000
Message-ID: <48907.c433615097@nixpkgs.nixlore.dev>
In-Reply-To: <48907@nixpkgs.nixlore.dev>
References: <48907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48907#issuecomment-433615097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48907&attempt_id=d5945ca9-becb-4634-a238-239766bf891d)

Attempted: sfml

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1
shrinking /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib/libsfml-audio.so.2.5.1
shrinking /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib/libsfml-graphics.so.2.5.1
shrinking /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib/libsfml-network.so.2.5.1
shrinking /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib/libsfml-window.so.2.5.1
shrinking /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib/libsfml-system.so.2.5.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1/lib
patching script interpreter paths in /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1
checking for references to /build in /nix/store/q9d69q1ff2nvm4rc5j1hnz572rgq4cyd-sfml-2.5.1...
```
