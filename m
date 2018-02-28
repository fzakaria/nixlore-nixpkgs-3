From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.9.12 -> 0.10.0
Date: Wed, 28 Feb 2018 03:35:34 +0000
Message-ID: <35976.c369110659@nixpkgs.nixlore.dev>
In-Reply-To: <35976@nixpkgs.nixlore.dev>
References: <35976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35976#issuecomment-369110659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35976&attempt_id=f8d7adfa-bd77-4028-8a46-ed17d16a48e2)

Partial log (click to expand)
```
shrinking /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib/prosody/util/ringbuffer.so
shrinking /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib/prosody/util/net.so
gzipping man pages under /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/lib  /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin 
patching script interpreter paths in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/z50c9birhzjhj8dvxqj7278acx3fqrnl-lua-5.1.5/bin/lua"
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/z50c9birhzjhj8dvxqj7278acx3fqrnl-lua-5.1.5/bin/lua"
checking for references to /tmp/nix-build-prosody-0.10.0.drv-0 in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0...
/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0
```
