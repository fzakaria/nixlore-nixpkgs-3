From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 21:44:12 +0000
Message-ID: <41902.c396744610@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396744610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=c6b0f62a-80af-4089-a964-61cd6015c16b)

Attempted: SDL2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bhn1j8mkvpvccw6wj1vwgpvjg6r2f6z8-SDL2-2.0.8/lib
patching script interpreter paths in /nix/store/bhn1j8mkvpvccw6wj1vwgpvjg6r2f6z8-SDL2-2.0.8
checking for references to /build in /nix/store/bhn1j8mkvpvccw6wj1vwgpvjg6r2f6z8-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev/lib  /nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev
/nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/amvmrdbz31k8jhqcpvk355pbkw4cp0yb-SDL2-2.0.8-dev...
/nix/store/bhn1j8mkvpvccw6wj1vwgpvjg6r2f6z8-SDL2-2.0.8
```
