From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.15.1 -> 0.16.0
Date: Wed, 06 Jun 2018 08:07:43 +0000
Message-ID: <41545.c394980631@nixpkgs.nixlore.dev>
In-Reply-To: <41545@nixpkgs.nixlore.dev>
References: <41545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41545#issuecomment-394980631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41545&attempt_id=08c61a10-8700-48f6-aa85-ba0c79f46f20)

Attempted: altcoins.litecoin

Partial log (click to expand)
```
checking for lrelease-qt4... no
checking for lrelease4... no
checking for lrelease... /nix/store/574kk804z9q53385zsjy26drzr1x6vvc-qt-4.8.7/bin/lrelease
checking for lupdate-qt4... no
checking for lupdate4... no
checking for lupdate... /nix/store/574kk804z9q53385zsjy26drzr1x6vvc-qt-4.8.7/bin/lupdate
checking whether the linker accepts -framework Foundation -framework ApplicationServices -framework AppKit... no
configure: error: could not find base frameworks
builder for '/nix/store/axdk5qjwlia9ax6r7iaxmgvpp7fhmjvi-litecoin-0.16.0.drv' failed with exit code 1
error: build of '/nix/store/axdk5qjwlia9ax6r7iaxmgvpp7fhmjvi-litecoin-0.16.0.drv' failed
```
