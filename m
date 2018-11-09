From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbitcointrader: 1.40.13 -> 1.40.23
Date: Fri, 09 Nov 2018 01:58:09 +0000
Message-ID: <49968.c437223305@nixpkgs.nixlore.dev>
In-Reply-To: <49968@nixpkgs.nixlore.dev>
References: <49968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49968#issuecomment-437223305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49968&attempt_id=c3c5ab11-b687-4706-9493-e074250af02f)

Attempted: qtbitcointrader

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23
shrinking /nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23/bin/QtBitcoinTrader
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23/bin
patching script interpreter paths in /nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23
checking for references to /build in /nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23...
postPatchMkspecs
postPatchMkspecs
/nix/store/0x549bj40hp4d49k2r8izfg1mcgl41n7-qtbitcointrader-1.40.23
```
