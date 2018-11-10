From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.11.0 -> 6.12.0
Date: Sat, 10 Nov 2018 07:23:17 +0000
Message-ID: <50136.c437564628@nixpkgs.nixlore.dev>
In-Reply-To: <50136@nixpkgs.nixlore.dev>
References: <50136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50136#issuecomment-437564628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50136&attempt_id=59a4380a-09b0-4b01-8653-bd53595ef6d1)

Attempted: csound

Partial log (click to expand)
```
shrinking /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin/het_export
shrinking /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin/csdebugger
shrinking /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin/lpanal
shrinking /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin/pv_export
shrinking /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin/hetro
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/lib  /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0/bin
patching script interpreter paths in /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0
checking for references to /build in /nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0...
/nix/store/5yys74296xyrxz1xxxkqh1p8fj7mpihz-csound-6.12.0
```
