From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.2.0 -> 0.3.0
Date: Sat, 29 Sep 2018 19:55:52 +0000
Message-ID: <47534.c425671596@nixpkgs.nixlore.dev>
In-Reply-To: <47534@nixpkgs.nixlore.dev>
References: <47534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47534#issuecomment-425671596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47534&attempt_id=e3cc261a-1e3f-45fa-9827-d120fd04842f)

Attempted: zig

Partial log (click to expand)
```
-- Installing: /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/lib/zig/std/zig/parse_string_literal.zig
-- Installing: /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/lib/zig/std/zig/render.zig
-- Installing: /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/lib/zig/std/zig/tokenizer.zig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0
shrinking /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/bin/zig
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/lib  /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0/bin
patching script interpreter paths in /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0
checking for references to /build in /nix/store/6s62sfzz5746svzhjxljpk5wd5ag15p1-zig-0.3.0...
```
