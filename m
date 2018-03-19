From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 02:29:48 +0000
Message-ID: <37340.c374083682@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374083682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=8ab4a01b-4db1-42d0-a054-cce0def8f569)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/38v2mli1n8g7dgyrb5cf3kzjy69pk206-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/38v2mli1n8g7dgyrb5cf3kzjy69pk206-unbound-1.7.0-lib
checking for references to /build in /nix/store/38v2mli1n8g7dgyrb5cf3kzjy69pk206-unbound-1.7.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/dawj3qs1bmvbm2gx76hy5v62c8df0pvp-unbound-1.7.0-man
gzipping man pages under /nix/store/dawj3qs1bmvbm2gx76hy5v62c8df0pvp-unbound-1.7.0-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dawj3qs1bmvbm2gx76hy5v62c8df0pvp-unbound-1.7.0-man
checking for references to /build in /nix/store/dawj3qs1bmvbm2gx76hy5v62c8df0pvp-unbound-1.7.0-man...
/nix/store/p36fksfjzi9715cgx8s3kmngy51qfjki-unbound-1.7.0
```
