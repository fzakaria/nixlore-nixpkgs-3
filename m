From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aj-snapshot: 0.9.7 -> 0.9.8
Date: Wed, 07 Mar 2018 15:07:59 +0000
Message-ID: <36422.c371168357@nixpkgs.nixlore.dev>
In-Reply-To: <36422@nixpkgs.nixlore.dev>
References: <36422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36422#issuecomment-371168357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36422&attempt_id=9b7e481b-3809-4fc0-b3ac-682138175568)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/aj-snapshot-0.9.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8
shrinking /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8/bin/aj-snapshot
gzipping man pages under /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8/bin
patching script interpreter paths in /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8
checking for references to /build in /nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8...
/nix/store/y09qkp3dw0zshc0hps2cpqnahb58wx49-aj-snapshot-0.9.8
```
