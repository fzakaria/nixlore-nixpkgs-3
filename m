From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbench: init at 2.2.3
Date: Mon, 26 Nov 2018 21:11:12 +0000
Message-ID: <51081.c441799268@nixpkgs.nixlore.dev>
In-Reply-To: <51081@nixpkgs.nixlore.dev>
References: <51081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51081#issuecomment-441799268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51081&attempt_id=63e2c199-5875-4801-838c-d7d2466e1183)

Attempted: nbench

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3
shrinking /nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3/bin/nbench
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3/bin
patching script interpreter paths in /nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3
checking for references to /build in /nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3...
cannot find section .dynamic
/nix/store/dhzdy96wsngsdp35jccvlphngy2zz64i-nbench-byte-2.2.3
```
