From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.0.5.1 -> 3.0.6.2
Date: Wed, 14 Mar 2018 19:27:11 +0000
Message-ID: <35628.c373145931@nixpkgs.nixlore.dev>
In-Reply-To: <35628@nixpkgs.nixlore.dev>
References: <35628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35628#issuecomment-373145931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35628&attempt_id=368e4562-a012-4f74-a1f7-804d57195464)

Attempted: electrum-ltc

Partial log (click to expand)
```
/build/Electrum-LTC-3.0.6.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2/lib  /nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2/bin
patching script interpreter paths in /nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2
checking for references to /build in /nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2...
wrapping `/nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2/bin/electrum-ltc'...
running install tests
/nix/store/7pkm7k4rrmypjx3gw8ds1z8bwqacrx7i-electrum-ltc-3.0.6.2
```
