From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspellmm: 3.0.4 -> 3.0.5
Date: Mon, 17 Sep 2018 17:51:03 +0000
Message-ID: <46790.c422109443@nixpkgs.nixlore.dev>
In-Reply-To: <46790@nixpkgs.nixlore.dev>
References: <46790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46790#issuecomment-422109443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46790&attempt_id=4e0fa978-c9d9-4eda-bda5-c5ca407965fe)

Attempted: gtkspellmm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gtkspellmm-3.0.5'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5
shrinking /nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5/lib/libgtkspellmm-3.0.so.0.2.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5/lib
patching script interpreter paths in /nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5
checking for references to /build in /nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5...
/nix/store/fr50xna8jv7h4xgzi5708v1xrah4w4gl-gtkspellmm-3.0.5
```
