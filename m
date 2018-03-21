From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xcbproto: 1.12 -> 1.13
Date: Wed, 21 Mar 2018 12:33:43 +0000
Message-ID: <37557.c374921433@nixpkgs.nixlore.dev>
In-Reply-To: <37557@nixpkgs.nixlore.dev>
References: <37557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37557#issuecomment-374921433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37557&attempt_id=4751792e-4975-4b4b-a568-860880c7f014)

Attempted: xorg.xcbproto

Partial log (click to expand)
```
make[2]: Leaving directory '/build/xcb-proto-1.13'
make[1]: Leaving directory '/build/xcb-proto-1.13'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7q3sb96wh1c6hpw4h1j0ms8w4jkjscm-xcb-proto-1.13
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7q3sb96wh1c6hpw4h1j0ms8w4jkjscm-xcb-proto-1.13/lib
patching script interpreter paths in /nix/store/d7q3sb96wh1c6hpw4h1j0ms8w4jkjscm-xcb-proto-1.13
checking for references to /build in /nix/store/d7q3sb96wh1c6hpw4h1j0ms8w4jkjscm-xcb-proto-1.13...
/nix/store/d7q3sb96wh1c6hpw4h1j0ms8w4jkjscm-xcb-proto-1.13
```
