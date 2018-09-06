From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.3 -> 2.6.1
Date: Thu, 06 Sep 2018 20:29:54 +0000
Message-ID: <46200.c419230762@nixpkgs.nixlore.dev>
In-Reply-To: <46200@nixpkgs.nixlore.dev>
References: <46200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46200#issuecomment-419230762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46200&attempt_id=52e87dad-894e-4f5d-b028-4e641f20eb42)

Attempted: rednotebook

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1/lib  /nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1/bin
patching script interpreter paths in /nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1
checking for references to /build in /nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1...
wrapping `/nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1/bin/rednotebook'...
/nix/store/3fx0cznnjbnpi6lw8lv60wy6fpamp68z-rednotebook-2.6.1
```
