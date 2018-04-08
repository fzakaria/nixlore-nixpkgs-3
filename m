From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.5 -> 1.1.6
Date: Sun, 08 Apr 2018 06:25:54 +0000
Message-ID: <38591.c379524397@nixpkgs.nixlore.dev>
In-Reply-To: <38591@nixpkgs.nixlore.dev>
References: <38591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38591#issuecomment-379524397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38591&attempt_id=220f6d52-f44a-4863-90e7-78d19dc88f2f)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/d4d49hypg6k738izpsqx9315v8lih8ax-alsa-lib-1.1.6/lib/libasound.so.2.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4d49hypg6k738izpsqx9315v8lih8ax-alsa-lib-1.1.6/lib  /nix/store/d4d49hypg6k738izpsqx9315v8lih8ax-alsa-lib-1.1.6/bin
patching script interpreter paths in /nix/store/d4d49hypg6k738izpsqx9315v8lih8ax-alsa-lib-1.1.6
checking for references to /build in /nix/store/d4d49hypg6k738izpsqx9315v8lih8ax-alsa-lib-1.1.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/34lajzpv71m9acb4yrn8x4qhzh8i3rhn-alsa-lib-1.1.6-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/34lajzpv71m9acb4yrn8x4qhzh8i3rhn-alsa-lib-1.1.6-dev/lib
patching script interpreter paths in /nix/store/34lajzpv71m9acb4yrn8x4qhzh8i3rhn-alsa-lib-1.1.6-dev
checking for references to /build in /nix/store/34lajzpv71m9acb4yrn8x4qhzh8i3rhn-alsa-lib-1.1.6-dev...
```
