From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove build-time dependency on parallel (and perl)
Date: Tue, 20 Nov 2018 12:55:51 +0000
Message-ID: <50752.c440263765@nixpkgs.nixlore.dev>
In-Reply-To: <50752@nixpkgs.nixlore.dev>
References: <50752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50752#issuecomment-440263765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50752&attempt_id=8bc8ee6c-5e88-41fc-8617-5865a9bc8a9f)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dd9a6jvjw24hrbhv0q24qglpj713wv40-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/dd9a6jvjw24hrbhv0q24qglpj713wv40-direnv-2.17.0-bin
checking for references to /build in /nix/store/dd9a6jvjw24hrbhv0q24qglpj713wv40-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/xkjcz10z6mgj75sjwr97nh6a0b3dzlvm-direnv-2.17.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xkjcz10z6mgj75sjwr97nh6a0b3dzlvm-direnv-2.17.0
checking for references to /build in /nix/store/xkjcz10z6mgj75sjwr97nh6a0b3dzlvm-direnv-2.17.0...
/nix/store/dd9a6jvjw24hrbhv0q24qglpj713wv40-direnv-2.17.0-bin
```
