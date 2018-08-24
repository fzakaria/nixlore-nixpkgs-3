From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.3 -> 1.44.4
Date: Fri, 24 Aug 2018 18:58:07 +0000
Message-ID: <45602.c415851763@nixpkgs.nixlore.dev>
In-Reply-To: <45602@nixpkgs.nixlore.dev>
References: <45602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45602#issuecomment-415851763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45602&attempt_id=a2eaecd4-4009-4632-a501-7c7e5c6f6ed4)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gkyz0p86nm2a7hsl363l4mrfaagzqbpd-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/gkyz0p86nm2a7hsl363l4mrfaagzqbpd-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gkyz0p86nm2a7hsl363l4mrfaagzqbpd-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/gkyz0p86nm2a7hsl363l4mrfaagzqbpd-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/m9jc521ihxqr0i80vmxah2pzkilcirdd-e2fsprogs-1.44.4-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m9jc521ihxqr0i80vmxah2pzkilcirdd-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/m9jc521ihxqr0i80vmxah2pzkilcirdd-e2fsprogs-1.44.4-info...
/nix/store/yck6xb7kdksrdmlcd0k5bld6x1gsajsq-e2fsprogs-1.44.4-bin
```
