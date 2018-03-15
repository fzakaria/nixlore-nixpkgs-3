From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.9.12 -> 0.10.0
Date: Thu, 15 Mar 2018 09:34:29 +0000
Message-ID: <37085.c373315069@nixpkgs.nixlore.dev>
In-Reply-To: <37085@nixpkgs.nixlore.dev>
References: <37085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37085#issuecomment-373315069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37085&attempt_id=053cbd27-184e-4493-9832-112556f0b43a)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib/prosody/util/pposix.so
shrinking /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib/prosody/util/signal.so
gzipping man pages under /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib  /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin
patching script interpreter paths in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/z50c9birhzjhj8dvxqj7278acx3fqrnl-lua-5.1.5/bin/lua"
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/z50c9birhzjhj8dvxqj7278acx3fqrnl-lua-5.1.5/bin/lua"
checking for references to /build in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0...
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0
```
