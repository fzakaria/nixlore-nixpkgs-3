From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.piqi: 0.6.13 -> 0.6.14
Date: Mon, 01 Oct 2018 21:59:23 +0000
Message-ID: <47621.c426078287@nixpkgs.nixlore.dev>
In-Reply-To: <47621@nixpkgs.nixlore.dev>
References: <47621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47621#issuecomment-426078287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47621&attempt_id=b090f038-3e98-48f4-a337-3488d7396cea)

Attempted: ocamlPackages.piqi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/piqi-0.6.14/piqilib'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14
shrinking /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14/bin/piqi
gzipping man pages under /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14/lib  /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14/bin
patching script interpreter paths in /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14
checking for references to /build in /nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14...
/nix/store/y15x3m9q9dpr500d3msk5mr7qfm8s1fw-piqi-0.6.14
```
