From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Thu, 26 Jul 2018 15:17:33 +0000
Message-ID: <44129.c408132707@nixpkgs.nixlore.dev>
In-Reply-To: <44129@nixpkgs.nixlore.dev>
References: <44129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44129#issuecomment-408132707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44129&attempt_id=32910f0f-48c9-420c-8efc-bc1e0a3bae89)

Attempted: giac

Partial log (click to expand)
```
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59/lib  /nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59
/nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q1xl02dd3f32hlcfnmbmyaypwpj53qrw-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/pw1r74djap825dfgxpvz2c59gqz5jl64-giac-1.4.9-59-doc
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pw1r74djap825dfgxpvz2c59gqz5jl64-giac-1.4.9-59-doc
checking for references to /build in /nix/store/pw1r74djap825dfgxpvz2c59gqz5jl64-giac-1.4.9-59-doc...
/nix/store/0sgbw3q5wly7v1xyq5x5lamnz4dxfhfy-giac-1.4.9-59
```
