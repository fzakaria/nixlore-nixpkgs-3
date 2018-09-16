From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: Init at 0.2.8
Date: Sun, 16 Sep 2018 12:57:38 +0000
Message-ID: <46691.c421761391@nixpkgs.nixlore.dev>
In-Reply-To: <46691@nixpkgs.nixlore.dev>
References: <46691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46691#issuecomment-421761391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46691&attempt_id=dcfae361-2b78-4f6b-b2c6-43e9f708fabe)

Attempted: richgo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin
shrinking /nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin/bin/richgo
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin/bin
patching script interpreter paths in /nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin
checking for references to /build in /nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/6ba666226q5jqzhm51rdsfrbp566a0ag-richgo-0.2.8-bin
```
