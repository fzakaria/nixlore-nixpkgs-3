From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.6.1 -> 0.6.2
Date: Sat, 17 Nov 2018 23:12:38 +0000
Message-ID: <50530.c439654519@nixpkgs.nixlore.dev>
In-Reply-To: <50530@nixpkgs.nixlore.dev>
References: <50530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50530#issuecomment-439654519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50530&attempt_id=db88eeb9-74ca-4503-815f-3d0da9eaf139)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/libexec/c-lightning/lightning_hsmd
shrinking /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/libexec/c-lightning/lightning_connectd
shrinking /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/bin/lightning-cli
shrinking /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/bin/lightningd
gzipping man pages under /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/libexec  /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2/bin
patching script interpreter paths in /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2
checking for references to /build in /nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2...
/nix/store/68c9r5wskgwgvg7l89yyxnwybmspdsyv-clightning-0.6.2
```
