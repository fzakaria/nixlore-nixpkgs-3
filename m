From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.3 -> 1.11.0
Date: Thu, 14 Jun 2018 13:42:55 +0000
Message-ID: <41996.c397300433@nixpkgs.nixlore.dev>
In-Reply-To: <41996@nixpkgs.nixlore.dev>
References: <41996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41996#issuecomment-397300433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41996&attempt_id=66414f19-5a5c-4dd2-b6b2-d9d03cbab163)

Attempted: libinput

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5
shrinking /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5/bin/mtdev-test
shrinking /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5/lib/libmtdev.so.1.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5/lib  /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5/bin
patching script interpreter paths in /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5
checking for references to /build in /nix/store/6yrivgqy2v0i7ih2q272nr5j30q1zhl4-mtdev-1.1.5...
cannot build derivation '/nix/store/jdin2rymz70wkg0fpr89ni9ng2cf3s6m-libinput-1.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jdin2rymz70wkg0fpr89ni9ng2cf3s6m-libinput-1.11.0.drv' failed
```
