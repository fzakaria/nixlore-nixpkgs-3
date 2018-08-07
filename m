From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunity: do not use alias in dependencies
Date: Tue, 07 Aug 2018 14:58:51 +0000
Message-ID: <44617.c411087148@nixpkgs.nixlore.dev>
In-Reply-To: <44617@nixpkgs.nixlore.dev>
References: <44617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44617#issuecomment-411087148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44617&attempt_id=a0e4a442-07ad-43ee-ae89-e3c055ea0887)

Attempted: libunity

Partial log (click to expand)
```
shrinking /nix/store/0hxximh609spyksfn7yhrwv7bc3lmkbi-libunity-7.1.4/lib/libunity.so.9.0.2
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hxximh609spyksfn7yhrwv7bc3lmkbi-libunity-7.1.4/lib  /nix/store/0hxximh609spyksfn7yhrwv7bc3lmkbi-libunity-7.1.4/bin
patching script interpreter paths in /nix/store/0hxximh609spyksfn7yhrwv7bc3lmkbi-libunity-7.1.4
checking for references to /build in /nix/store/0hxximh609spyksfn7yhrwv7bc3lmkbi-libunity-7.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/hm9qi71qgd1xg1idxlf50a26rg9gr4gp-libunity-7.1.4-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm9qi71qgd1xg1idxlf50a26rg9gr4gp-libunity-7.1.4-dev/lib
patching script interpreter paths in /nix/store/hm9qi71qgd1xg1idxlf50a26rg9gr4gp-libunity-7.1.4-dev
checking for references to /build in /nix/store/hm9qi71qgd1xg1idxlf50a26rg9gr4gp-libunity-7.1.4-dev...
```
