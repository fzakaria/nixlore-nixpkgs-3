From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jumanpp: init at 1.02
Date: Tue, 17 Apr 2018 21:06:28 +0000
Message-ID: <39056.c382146213@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056#issuecomment-382146213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39056&attempt_id=158462b8-4740-449c-bb3e-d07089ca89e4)

Attempted: jumanpp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/jumanpp-1.02'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp
shrinking /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp/bin/jumanpp
shrinking /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp/bin/mkdarts_jumanpp
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp/bin
patching script interpreter paths in /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp
checking for references to /build in /nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp...
/nix/store/8x7v4qgvlk874s4hvx489zmy7dxxj0qk-jumanpp
```
