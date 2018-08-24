From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: 3.16.0 -> 3.17.0
Date: Fri, 24 Aug 2018 19:38:46 +0000
Message-ID: <45600.c415861989@nixpkgs.nixlore.dev>
In-Reply-To: <45600@nixpkgs.nixlore.dev>
References: <45600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45600#issuecomment-415861989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45600&attempt_id=6b109151-f65e-4fff-9287-23e3d03ae39a)

Attempted: claws-mail

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czdk806im0wh90lanchvsncwq2xskkka-claws-mail-3.17.0/lib  /nix/store/czdk806im0wh90lanchvsncwq2xskkka-claws-mail-3.17.0/bin
patching script interpreter paths in /nix/store/czdk806im0wh90lanchvsncwq2xskkka-claws-mail-3.17.0
checking for references to /build in /nix/store/czdk806im0wh90lanchvsncwq2xskkka-claws-mail-3.17.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/i14sv0bzqrjlrn3wklx76rv27ql7yv57-claws-mail-3.17.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i14sv0bzqrjlrn3wklx76rv27ql7yv57-claws-mail-3.17.0-dev/lib
patching script interpreter paths in /nix/store/i14sv0bzqrjlrn3wklx76rv27ql7yv57-claws-mail-3.17.0-dev
checking for references to /build in /nix/store/i14sv0bzqrjlrn3wklx76rv27ql7yv57-claws-mail-3.17.0-dev...
/nix/store/czdk806im0wh90lanchvsncwq2xskkka-claws-mail-3.17.0
```
