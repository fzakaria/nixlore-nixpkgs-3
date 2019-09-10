From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: 0.7 -> 0.7.4
Date: Tue, 10 Sep 2019 23:10:09 +0000
Message-ID: <68460.r286482287@nixpkgs.nixlore.dev>
In-Reply-To: <68460@nixpkgs.nixlore.dev>
References: <68460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68460#pullrequestreview-286482287
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Building with `nix run -f . lazydocker` fails for me with
```
hash mismatch in fixed-output derivation '/nix/store/2059g3x5gz3df0kmk125h80wpzbzw3fg-lazydocker-0.7.4-go-modules':
  wanted: sha256:16idjsh0mlh2xra434ywvgy1l9wzhgmbc5kx32b8jzx7w7z9i78z
  got:    sha256:1hzrin8dfsfnxpc37szc1449s235w0dr24albswz06fjnl4bbs5y
cannot build derivation '/nix/store/sq25nd0x9hyq9ry18r77lhxy5k08p3jb-lazydocker-0.7.4.drv': 1 dependencies couldn't be built
[2 built (1 failed), 106 copied (805.2 MiB), 188.0 MiB DL]
error: build of '/nix/store/sq25nd0x9hyq9ry18r77lhxy5k08p3jb-lazydocker-0.7.4.drv' failed
```
