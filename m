From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.0 -> 1.10.1
Date: Tue, 06 Feb 2018 15:16:54 +0000
Message-ID: <34665.c363453665@nixpkgs.nixlore.dev>
In-Reply-To: <34665@nixpkgs.nixlore.dev>
References: <34665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34665#issuecomment-363453665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34665&attempt_id=d3950dbc-0206-4ebe-bd72-1534fb7b8579)

Partial log (click to expand)
```
shrinking /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/bin/augparse
shrinking /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/bin/augtool
shrinking /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/lib/libaugeas.so.0.24.0
shrinking /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/lib/libfa.so.1.5.1
gzipping man pages under /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/lib  /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1/bin
patching script interpreter paths in /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1
checking for references to /build in /nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1...
/nix/store/fkqs8rv20g5mw0hlkvxv004hl86lmppk-augeas-1.10.1
```
