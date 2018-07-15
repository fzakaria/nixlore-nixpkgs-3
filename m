From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.2 -> 0.2.3
Date: Sun, 15 Jul 2018 04:25:08 +0000
Message-ID: <43553.c405066449@nixpkgs.nixlore.dev>
In-Reply-To: <43553@nixpkgs.nixlore.dev>
References: <43553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43553#issuecomment-405066449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43553&attempt_id=16db532a-e000-44b9-8b25-e05299887428)

Attempted: radiotray-ng

Partial log (click to expand)
```
Wrapping program /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3/bin/.rt2rtng-wrapped
shrinking RPATHs of ELF executables and libraries in /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3
shrinking /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3/bin/.rtng-bookmark-editor-wrapped
shrinking /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3/bin/.radiotray-ng-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3/bin 
patching script interpreter paths in /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3
/nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3/bin/..rt2rtng-wrapped-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2.7"
checking for references to /tmp/nix-build-radiotray-ng-0.2.3.drv-0 in /nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3...
/nix/store/rxqip47cnb2523ybrpj6vwjhysrnjawv-radiotray-ng-0.2.3
```
