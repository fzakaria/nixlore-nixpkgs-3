From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Fri, 04 May 2018 17:58:56 +0000
Message-ID: <39121.c386685384@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-386685384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=399969e3-59ae-4885-92f2-89c1797a7f29)

Attempted: pass, pass-otp, passExtensions.pass-import, passExtensions.pass-otp, passExtensions.pass-tomb, passExtensions.pass-update

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/82djcml88v2x42w18qqikpsphbyfwcg4-pass-import-2.2
/nix/store/82djcml88v2x42w18qqikpsphbyfwcg4-pass-import-2.2/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/4k2i0dr9a9pr8j396sf9bs4x2hhfq6wy-python3-3.6.5-env/bin/python3"
/nix/store/82djcml88v2x42w18qqikpsphbyfwcg4-pass-import-2.2/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/82djcml88v2x42w18qqikpsphbyfwcg4-pass-import-2.2...
/nix/store/qdyljj105nfmckryb52ypjl3qgnz8f68-password-store-1.7.1
/nix/store/l1p8gdzwk4kz9r9s8xc6gjcdc23v0q9v-password-store-1.7.1
/nix/store/82djcml88v2x42w18qqikpsphbyfwcg4-pass-import-2.2
/nix/store/rfcymyf77carizqlgh566kri5cb2902d-pass-otp-1.1.0
/nix/store/b3h13yqy4gcjinq43qi0kdpb8kdn25s7-pass-tomb-1.1
/nix/store/n81bwn834ff2q5yljjkr5z1djv42p6a4-pass-update-2.0
```
