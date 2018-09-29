From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.2.0 -> 0.3.0
Date: Sat, 29 Sep 2018 19:42:28 +0000
Message-ID: <47534.c425670800@nixpkgs.nixlore.dev>
In-Reply-To: <47534@nixpkgs.nixlore.dev>
References: <47534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47534#issuecomment-425670800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47534&attempt_id=7f0ec1a9-1f61-435a-83b9-68117efea940)

Attempted: zig

Partial log (click to expand)
```
-- Installing: /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/lib/zig/std/zig/parse_string_literal.zig
-- Installing: /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/lib/zig/std/zig/render.zig
-- Installing: /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/lib/zig/std/zig/tokenizer.zig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0
shrinking /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/bin/zig
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/lib  /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0/bin
patching script interpreter paths in /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0
checking for references to /build in /nix/store/89g92n05sdxcxj71w4b7lh7g0fr242m9-zig-0.3.0...
```
