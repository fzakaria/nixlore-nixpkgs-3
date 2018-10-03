From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.8.2 -> 1.5.9
Date: Wed, 03 Oct 2018 07:25:28 +0000
Message-ID: <47706.c426537597@nixpkgs.nixlore.dev>
In-Reply-To: <47706@nixpkgs.nixlore.dev>
References: <47706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47706#issuecomment-426537597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47706&attempt_id=89f42f8a-7794-4209-9954-537fa981c2bd)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9
shrinking /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
shrinking /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9/bin/yoshimi
gzipping man pages under /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9/lib  /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9/bin
patching script interpreter paths in /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9
checking for references to /build in /nix/store/dvpb519b0k10sfyg6l4zhqrshyhp8gwx-yoshimi-1.5.9...
```
